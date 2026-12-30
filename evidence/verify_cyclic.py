"""Independent small-instance sanity check of the *explicit cyclic* construction.
The general proof is CyclicLines/CyclicGraph, not this finite check.
"""
from itertools import product
import numpy as np

def generate(p,n):
    L=[]
    for i in range(n):
        j=(i+1)%n
        for a in range(1,p):
            for r in range(p-a):
                for t in range(p):
                    v=[0]*(2*n)
                    v[j]=1; v[i]=t
                    v[n+j]=a; v[n+i]=(r+t*a)%p
                    L.append(tuple(v))
    S=[tuple(c*x%p for x in l) for l in L for c in range(1,p)]
    w=tuple(int(i==n) for i in range(2*n))
    S.extend([w,tuple(-x%p for x in w)])
    assert len(L)==n*p*p*(p-1)//2
    assert len(S)==len(set(S))==len(L)*(p-1)+2
    assert (0,)*(2*n) not in S and {tuple(-x%p for x in s) for s in S}==set(S)
    return L,S

def verify(p,n):
    L,S=generate(p,n)
    V=np.array(list(product(range(p),repeat=2*n)),dtype=np.int64)
    L=np.array(L,dtype=np.int64)
    weight=np.concatenate([np.count_nonzero((V[i:i+4096]@L.T)%p,axis=1)
                           for i in range(0,len(V),4096)])
    inv=np.array([0]+[pow(a,-1,p) for a in range(1,p)],dtype=np.int64)
    target=np.sum(V[:,:n]*inv[V[:,n:]],axis=1)%p
    assert np.array_equal(weight%p,target)
    w=tuple(int(i==n) for i in range(2*n))
    shape=(p,)*(2*n)
    j=np.ravel_multi_index(w,shape)
    offset=(p-1)*len(L)-p*int(weight[j])
    assert offset==p*p*(p-1)//2*(n*(p-1)-(2*p-1))
    K=np.zeros(shape)
    for s in S: K[s]=1
    eig=np.fft.fftn(K)
    pred=(p-1)*len(L)-p*weight+2*np.cos(2*np.pi*V[:,n]/p)
    assert np.max(np.abs(eig.ravel()-pred))<1e-8
    U=np.fft.ifftn(np.exp(2j*np.pi*eig.real/(p*p)))
    err=np.max(np.abs(np.abs(U)**2-1/len(V)))
    assert err<1e-12
    print(f'p={p} n={n}: vertices={len(V)}, degree={len(S)}, witness={offset}+2cos(2pi/{p}); exact congruence PASS, numerical max probability error={err:.3g}')
if __name__=='__main__':
    verify(5,3)
    verify(7,3)

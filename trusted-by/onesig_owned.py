import sys;sys.path.insert(0,'/home/user/workspace/repo/.amp/in/orb-backup/t6053b')
from graph import *
from hold import hold
O='0xbe634b030feaab661300667eaf82510a3a025413'
L='8c3085d9a554884124c998cdb7f6d7219e9c1e6f cdafb1b2db43f366e48e6f614b8dccbfeefeecd3 06d538690af257da524f25d0cd52fd85b1c2173e 66a503a1060ab3f2b1aaabed613fe30babbc1bde c026395860db2d07ee33e05fe50ed7bd583189c7 8731d54e9d02c286767d56ac03e8037c07e01e98 9b4d17b45d60b8173a5904b85a7baaec291e9173 e5a9585b404bd4cf7f43c09998f49921363dcb0a 77b2043768d28e9c9ab44e1abfc95944bce57931 1041d127b2d4bc700f0f563883bc689502606918 933597a323eb81cae705c5bc29985172fd5a3973 ff551feddbedc0aee764139ccd9cb644bb04a6bd 5871a7f88b0f3f5143bf599fd45f8c0dc237e881 1bf53b4b70a6b40aa206a6a23e3cc8f6b5908db4 783129e4d7ba0af0c896c239e57c06df379aae8c 296f55f8fb28e498b858d0bcda06d955b2cb3f97 6d6620efa72948c5f68a3c8646d58c00d3f4a980 268ca24daeff1fac2ed883c598200ccbb79e931d 12a272a581fee5577a5dfa371afeb4b2f3a8c2f8 6b8ad17795d89b283e6d0362a87a403f3544bb9d af5191b0de278c7286d6c7cc6ab6bb8a73ba2cd6'.split()
L=['0x'+x for x in L]
own=multi([(a,sel('owner()')) for a in L],B);sz=codes(L,B);h=hold(L);tk=multi([(a,sel('token()')) for a in L],B)
tb=multi([((adr(t) or a),sel('balanceOf(address)')+'0'*24+a[2:]) for a,t in zip(L,tk)],B)
for a,o,t,b in zip(L,own,tk,tb): print(a,'owner is OneSig' if adr(o)==O else adr(o),sz[a][0],h[a],'token',adr(t),int.from_bytes(b[1][:32],'big') if b[0] and b[1] else None)

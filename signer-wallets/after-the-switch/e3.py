from cards import *
exec(open('./live2.py').read().split("def card(k)")[0])
V='0x2e69797d37e888d62974a1ffa20816a5f55f898d';AD='0xc493f943a1fd910d01dcabea86e61415ce43e787';CA='0x6738ed2b1bb4f27d4b706e631f955a18ea7c471f';U='0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48';R='0x'+'ab'*20
RO='e2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70';S2=['0x71ee594280e058006a33e9b25b31ce3abf91a7d0','0xeddbdcd74f3e4a8c7435b380ef4866631051cd19']
rv=[(V,bytes.fromhex('d547741f'+RO+s[2:].rjust(64,'0'))) for s in S2];z4=b'\0'*4
B_=lambda a:(U,cd('balanceOf(address)',['address'],[a]))
m=175025055787
r=ec(AD,'0x00000000',{AD:{'code':seq(rv+[(V,bytes.fromhex('dd191719'))],B_(V))}});print('admin withdrawAll, vault left',r)
for a in ('0xf3b3a4edbb93e8eb85b4dbcb1483b2f69f557029','0xfe669162e8c58547ee0756e04b364ca7a8be1dd1','0xe91b373212f8ae32925cbcf39ab3a7b0763c27c9',AD,CA,'0x6b8a8fe023fe5487b320782fae5125fb462c7cb8'):
    b0=int(ec(U,'0x'+B_(a)[1].hex()),16);x=ec(AD,'0x00000000',{AD:{'code':seq(rv+[(V,bytes.fromhex('dd191719'))],B_(a))}});print(a[:8],int(x,16)-b0)
for to in ('0xe91b373212f8ae32925cbcf39ab3a7b0763c27c9',R):
    W=bytes.fromhex('af34bd8b')+encode(['address[]','uint256[]','address'],[[U],[m],to]);b0=int(ec(U,'0x'+B_(to)[1].hex()),16)
    x=ec(CA,'0x00000000',{AD:{'code':seq(rv,(U,cd('decimals()',[],[])))},CA:{'code':seq([(AD,z4),(V,W)],B_(to))}});print('cashier to',to[:8],x[:90],b0)
print('stranger',ec(V,'0xdd191719',None,'0x000000000000000000000000000000000000dEaD')[:60])

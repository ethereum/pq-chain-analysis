src=open('acc.py').read();exec(src[:src.index("EP='0x1a44")])
for a in('0xe4cf02d7657e4f3d124b24c7e574bdc99ebd4571','0xcb7dee93b092f6b4a081a6f626670830dd17d2c5','0x141c03abc062a9d5d4238e1666b849c929e53cb2','0x71b87653c62ab9b5bc20a7e9404a4337cd594a42','0x719fb18e31287ab36771ab3038575253502e41ab'): print(json.dumps(acct(a)))
f=lambda s,*v:keccak(text=s)[:4]+encode(s[s.index('(')+1:-1].split(','),list(v))
P=keccak(text='PROPOSER_ROLE')
T1,T2='0xa74a3589072a3031bf1bfe0d14619a72328f0aef','0xbcfc599bcf30063b5d371a95af7b17c07b95c178'
r=mc([(T1,f('hasRole(bytes32,address)',P,'0xe4cf02d7657e4f3d124b24c7e574bdc99ebd4571')),(T1,f('hasRole(bytes32,address)',P,'0xcb7dee93b092f6b4a081a6f626670830dd17d2c5')),(T2,f('hasRole(bytes32,address)',P,'0x141c03abc062a9d5d4238e1666b849c929e53cb2')),(A['ffa10065'],f('rateLimits(uint32)',30110)),(A['ffa10065'],f('getAmountCanBeSent(uint32)',30110)),(A['012eade4'],cd('paused()'))]);print([x[1].hex() for x in r])

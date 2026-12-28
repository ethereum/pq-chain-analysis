def asm():
    O=dict(ADD='01',LT='10',GT='11',ISZERO='15',AND='16',SHL='1b',SHR='1c',CALLDATALOAD='35',CALLDATASIZE='36',RDS='3d',MLOAD='51',MSTORE='52',JUMP='56',JUMPI='57',JUMPDEST='5b',DUP1='80',DUP2='81',DUP5='84',STATICCALL='fa',RETURN='f3')
    P="6370a08231 60e0 SHL 6000 MSTORE 6000 CALLDATALOAD 6060 SHR 6004 MSTORE 6014 :loop CALLDATASIZE DUP2 LT ISZERO @end JUMPI 6020 6060 6024 6000 DUP5 CALLDATALOAD 6060 SHR 62030d40 STATICCALL 601f RDS GT AND @add JUMPI @cont JUMP :add 6060 MLOAD 6040 MLOAD ADD 6040 MSTORE :cont 6014 ADD @loop JUMP :end 6020 6040 RETURN".split()
    pos={};n=0
    for w in P:
        if w[0]==':': pos[w[1:]]=n; n+=1
        elif w[0]=='@': n+=2
        elif w in O: n+=1
        else: n+=len(w)//2
    return '0x'+''.join('5b' if w[0]==':' else '60%02x'%pos[w[1:]] if w[0]=='@' else O.get(w,w) for w in P)
HELP='0x00000000000000000000000000000000ba1a0000'
if __name__=='__main__': print(asm())

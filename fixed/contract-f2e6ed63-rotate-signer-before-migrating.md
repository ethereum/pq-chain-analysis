---
id: contract-f2e6ed63-rotate-signer-before-migrating
format: 2
title: Router signer and balancer keys must rotate before taking real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the router signer or a balancer key moves to real code; a live Safe can replace either.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf2e6ed63bb255e51b64337c67fb4898aa979da6b'
  code: decompiled
  code_url: code/0xadfdf1d06bbd63b0bef75fff8d2cbe5757c3b4354fa95942b62960fe45e1683a.sol
  proxy_of: '0xcd509c9b7a3e5218499a92ff192d1a87d0bbd646'
  copies: 2
  family: b67e3771dca5f8e0800a8c490fc065b3
  upgradeable: 'yes'
  admin: '0xaaaaee7549a61282f2b4ca1766f46249d9e71aaa'
value:
  usd: 227749
  basis: held
activity:
  txs_90d: 1573
impact: liveness
action: Before the router signer or a balancer key takes real code, replace it from the Safe with setRouterSigner
  or grantRole.
evidence_level: bytecode
checks:
- id: implslot
  storage: '0xf2e6ed63bb255e51b64337c67fb4898aa979da6b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000cd509c9b7a3e5218499a92ff192d1a87d0bbd646'
  says: the proxy runs implementation 0xcd509c9b7a3e5218499a92ff192d1a87d0bbd646
  for:
  - notes
- id: bcfwd
  bytecode: '0xcd509c9b7a3e5218499a92ff192d1a87d0bbd646'
  has: 5b600080516020615049833981519152610a3181611af7565b610a3c848484611b0456
  says: forwardCall first checks the caller's role (constant at 0x5049) and then runs the signature check
  for:
  - evidence-1
  - what
- id: bcsig
  bytecode: '0xcd509c9b7a3e5218499a92ff192d1a87d0bbd646'
  has: 5b90506000611dbf8287878080601f016020809104026020016040519081016040528093929190818152602001838380828437600092019190915250611fb192505050565b505060028501549091506001600160a01b03161580611dee575060028401546001600160a01b03828116911614155b15611e0c576040516379ae5f6160e11b815260040160405180910390fd
  says: the signature is recovered and must equal the stored router signer, which must be set; else it reverts 0xf35cbec2
  for:
  - evidence-1
  - what
- id: bcroles
  bytecode: '0xcd509c9b7a3e5218499a92ff192d1a87d0bbd646'
  has: 241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08372387bd01807b923229b5bd1e46f8a6b8815b5d5db581db3e993c5168467b27
  says: 'the role constants the checks load: manager role, then balancer role'
  for:
  - evidence-2
- id: bcivs
  bytecode: '0xcd509c9b7a3e5218499a92ff192d1a87d0bbd646'
  has: 5b600080610dce8484611fb1565b50509050610dea600080516020615049833981519152826113ea565b15610dfa57630b135d3f60e11b91505b509291505056
  says: isValidSignature recovers the signer and returns 0x1626ba7e only if it holds the balancer role
  for:
  - evidence-2
  - what
- id: bcset
  bytecode: '0xcd509c9b7a3e5218499a92ff192d1a87d0bbd646'
  has: 5b60008051602061502983398151915261151981611af7565b7fb213c14bf9725e1f33b2d44dba3b10d436ba762288ea078038e7d53ad001a70280546001600160a01b0319166001600160a01b038416908117909155
  says: setRouterSigner checks the manager role, then stores the new router signer
  for:
  - action
  - evidence-3
  - justification
  - what
- id: rolebal
  call: '0xf2e6ed63bb255e51b64337c67fb4898aa979da6b'
  fn: BALANCER_ROLE()(bytes32)
  is: '0x372387bd01807b923229b5bd1e46f8a6b8815b5d5db581db3e993c5168467b27'
  says: the balancer role constant
  for:
  - evidence-2
- id: rolemgr
  call: '0xf2e6ed63bb255e51b64337c67fb4898aa979da6b'
  fn: MANAGER_ROLE()(bytes32)
  is: '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  says: the manager role constant
  for:
  - notes
- id: signer
  call: '0xf2e6ed63bb255e51b64337c67fb4898aa979da6b'
  fn: routerSigner()(address)
  is: '0x74bc243206fecf57257b66e16c2d09e1b27c47bf'
  says: the router signer at the block
  for:
  - evidence-1
  - justification
  - what
- id: signercode
  code: '0x74bc243206fecf57257b66e16c2d09e1b27c47bf'
  is: empty
  says: the router signer has no code
  for:
  - justification
- id: signernonce
  nonce: '0x74bc243206fecf57257b66e16c2d09e1b27c47bf'
  is: 0
  says: the router signer has nonce 0; it signs off chain
  for:
  - notes
- id: balcount
  call: '0xf2e6ed63bb255e51b64337c67fb4898aa979da6b'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x372387bd01807b923229b5bd1e46f8a6b8815b5d5db581db3e993c5168467b27'
  is: 8
  says: 8 accounts hold the balancer role
  for:
  - evidence-2
- id: bal0
  call: '0xf2e6ed63bb255e51b64337c67fb4898aa979da6b'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x372387bd01807b923229b5bd1e46f8a6b8815b5d5db581db3e993c5168467b27'
  - 5
  is: '0x98e86bf8f703b98151e03379f01911fd168991ea'
  says: 0x98e86bf8f703b98151e03379f01911fd168991ea holds the balancer role
  for:
  - notes
- id: mgr
  call: '0xf2e6ed63bb255e51b64337c67fb4898aa979da6b'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - 0
  is: '0xaaaaee7549a61282f2b4ca1766f46249d9e71aaa'
  says: the Safe holds the manager role
  for:
  - action
  - evidence-3
  - justification
  - what
- id: mgrcount
  call: '0xf2e6ed63bb255e51b64337c67fb4898aa979da6b'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  is: 1
  says: one account holds the manager role
  for:
  - evidence-3
- id: adm
  call: '0xf2e6ed63bb255e51b64337c67fb4898aa979da6b'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0xaaaaee7549a61282f2b4ca1766f46249d9e71aaa'
  says: the Safe holds the default admin role
  for:
  - action
  - evidence-3
  - justification
  - what
- id: baladmin
  call: '0xf2e6ed63bb255e51b64337c67fb4898aa979da6b'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x372387bd01807b923229b5bd1e46f8a6b8815b5d5db581db3e993c5168467b27'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role grants and revokes the balancer role
  for:
  - action
  - evidence-3
  - what
- id: upg
  call: '0xf2e6ed63bb255e51b64337c67fb4898aa979da6b'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  - 0
  is: '0xaaaaee7549a61282f2b4ca1766f46249d9e71aaa'
  says: the Safe holds the upgrader role
  for:
  - admin
- id: safethr
  call: '0xaaaaee7549a61282f2b4ca1766f46249d9e71aaa'
  fn: getThreshold()(uint256)
  is: 2
  says: the Safe needs 2 signatures
  for:
  - evidence-3
  - what
- id: safeown
  call: '0xaaaaee7549a61282f2b4ca1766f46249d9e71aaa'
  fn: getOwners()(address[])
  is:
  - '0xce148a96b191c05414c9282c2c57e537100b40fe'
  - '0x0cdae5da23b64bfecd421d6487ffeabf6558828d'
  - '0x386ce1a187ec7329cfb8e467eb02fb07c698256a'
  says: the Safe has 3 owners
  for:
  - notes
- id: safenonce
  call: '0xaaaaee7549a61282f2b4ca1766f46249d9e71aaa'
  fn: nonce()(uint256)
  is: 39
  says: the Safe has executed 39 transactions
  for:
  - evidence-3
  - justification
- id: fwdbad
  call: '0xf2e6ed63bb255e51b64337c67fb4898aa979da6b'
  data: '0x069e0a3200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000180000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000075bcd15000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a40a0721042a8376a598c535d82b5961d837d14cd89a8455f74bcc3c52da2efe309efb6424ccd1090cd62586e5bf70b96b6d2e27662bd42548a596f0b51af48e1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x98e86bf8f703b98151e03379f01911fd168991ea'
  reverts_with: '0xf35cbec2'
  says: forwardCall from a balancer with a signature not by the router signer reverts 0xf35cbec2
  for:
  - evidence-1
  - what
- id: fwdrole
  call: '0xf2e6ed63bb255e51b64337c67fb4898aa979da6b'
  data: '0x069e0a3200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000180000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000075bcd15000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a40a0721042a8376a598c535d82b5961d837d14cd89a8455f74bcc3c52da2efe309efb6424ccd1090cd62586e5bf70b96b6d2e27662bd42548a596f0b51af48e1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: '0xe2517d3f'
  says: forwardCall from an account without the balancer role is refused first
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf2e6ed63bb255e51b64337c67fb4898aa979da6b'
  is: 177649920199
  says: the proxy holds 177,649.92 USDT
  for:
  - notes
- id: implinit
  call: '0xcd509c9b7a3e5218499a92ff192d1a87d0bbd646'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0
  says: 'the implementation itself has no admin: it was never initialized'
  for:
  - notes
- id: implsigner
  call: '0xcd509c9b7a3e5218499a92ff192d1a87d0bbd646'
  fn: routerSigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the implementation itself has no router signer
  for:
  - notes
- id: bcupg
  bytecode: '0xcd509c9b7a3e5218499a92ff192d1a87d0bbd646'
  has: 5b6123497f189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3336113ea565b
  says: the upgrade check asks whether the caller holds the upgrader role
  for:
  - admin
- id: upgx
  call: '0xf2e6ed63bb255e51b64337c67fb4898aa979da6b'
  data: '0x4f1ef286000000000000000000000000cd509c9b7a3e5218499a92ff192d1a87d0bbd64600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: only upgrade role
  says: upgradeToAndCall from an account without the upgrader role is refused
  for:
  - admin
- id: fwdlogs
  logs: '0xf2e6ed63bb255e51b64337c67fb4898aa979da6b'
  topic: '0xd55fcc49ba5b0ab59b8bb0e54a7f57baa2a730478249e3a893d5b06ad76f5cf2'
  from: 24991822
  to: 26438999
  count: 41
  says: 'forwardCall''s event: 41 logs from the proxy''s deployment to the block; the run reports the last in block
    26,160,129'
  for:
  - what
- id: fwdlast
  logs: '0xf2e6ed63bb255e51b64337c67fb4898aa979da6b'
  topic: '0xd55fcc49ba5b0ab59b8bb0e54a7f57baa2a730478249e3a893d5b06ad76f5cf2'
  from: 26160129
  to: 26160129
  count: 1
  says: one forwardCall log in block 26,160,129, the last that fwdlogs reports
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f2e6ed63, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: ''ERC-1271 answers hold for balancer-role keys'' reads as an ERC-1271 route for those
    keys (which would make them unaffected). Say instead: ''This contract''s own isValidSignature returns 0x1626ba7e
    only for an ECDSA signature from a balancer-role key; a balancer key that takes code can no longer sign for
    it.'' Everything else holds. (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified treasury proxy (impl 0xcd50...d646, bytecode; candidate). forwardCall needs a balancer-role
    caller plus an ECDSA signature from the stored router signer 0x74bc...47bf (no code); its own isValidSignature
    accepts only ECDSA from balancer-role keys (8, no code); no ERC-1271 to signers. Used: 41 forwardCall logs,
    last at 26,160,129 (reader''s scan). The 2-of-3 Safe 0xaaaa...aaaa holds manager/admin/upgrader roles and can
    swap the signer and balancer keys (simulated). Money still leaves via bridgeRelayChain without a signature.
    Re-rated LOW -> INFORMATIONAL PQ-17, liveness; holds 177,649.92 USDT, whose not established. Refuter objected
    only to what-1''s ERC-1271 wording; the reader reworded and resubmitted ACCEPTED.'
related: []
---

## What happens

Balancer-role callers ran forwardCall 41 times, last at block 26,160,129; it needs the stored router signer's ECDSA signature. Its own isValidSignature accepts only ECDSA from balancer keys. A key with real code stops counting (an EIP-7702 delegation still works); the 2-of-3 admin Safe can swap it.

## Evidence

- [Code](https://etherscan.io/address/0xcd509c9b7a3e5218499a92ff192d1a87d0bbd646#code): balancer forwardCall reverts 0xf35cbec2 unless router signer 0x74bc243206fecf57257b66e16c2d09e1b27c47bf signed.
- [isValidSignature](https://etherscan.io/address/0xcd509c9b7a3e5218499a92ff192d1a87d0bbd646#code) returns 0x1626ba7e only when the recovered address holds the balancer role; 8 accounts hold it.
- [The Safe](https://etherscan.io/address/0xaaaaee7549a61282f2b4ca1766f46249d9e71aaa), 2-of-3 with nonce 39, holds the manager role (setRouterSigner) and the default admin role (grantRole).

## Reviewer notes

### Mechanism

The proxy (verified ERC1967Proxy) runs unverified implementation 0xcd509c9b7a3e5218499a92ff192d1a87d0bbd646; read from the disassembly. forwardCall (0x069e0a32) needs a caller with the balancer role, checks a deadline and an unused order id, hashes an EIP-712 struct (domain: this chain, this address) and recovers the signature with OpenZeppelin-style tryRecover (ecrecover with all gas); the result must equal the router signer in a namespaced slot, which must be non-zero, else it reverts 0xf35cbec2. Only then does it make the forwarded call. isValidSignature (0x1626ba7e) recovers the signer of a hash and returns 0x1626ba7e if it holds the balancer role. Under EIP-8151 a router signer or balancer key with real code recovers to nothing, so forwardCall reverts and isValidSignature stops answering for that key. setRouterSigner (manager role) stores a new signer; grantRole and revokeRole (default admin role) change the balancer set; upgradeToAndCall needs the upgrader role. The Safe 0xaaaaee7549a61282f2b4ca1766f46249d9e71aaa holds all three roles.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for the router signer: forwardCall only compares the recovered address; the code makes no isValidSignature call (0x1626ba7e appears only in the dispatcher and as isValidSignature's answer).
- Ruled out: a direct path: forwardCall needs both a balancer caller and the router signer's signature, so the signature gates the balancer's act; a live Safe can replace the signer, so this is a rotate-signer notice.
- Ruled out: a break with nobody migrating: ecrecover gets all gas; the dossier lists no replay and no recovery in the study window.
- Ruled out: the implementation as the row: 0xcd509c9b7a3e5218499a92ff192d1a87d0bbd646 has no admin and no router signer (checks implinit, implsigner); the dossier names no other copy.
- Ruled out: the filed card findings/f2e6ed63-rotate-signer-before-migrating.md rates LOW; a key holder that must migrate first makes this INFORMATIONAL.
- Ruled out: keys already with code: the router signer and all 8 balancer-role holders have no code at the block.
- Ruled out: a dormant path: forwardCall emitted 41 logs from block 24,991,822 (first code) to the block, the last at 26,160,129 (checks fwdlogs, fwdlast); the router signer and Safe are unchanged, so it can run again.

### Questions

- Which contracts rely on this treasury's isValidSignature (orders or permits signed by balancer-role keys)? Not readable from its own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.

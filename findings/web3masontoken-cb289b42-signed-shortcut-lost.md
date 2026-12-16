---
id: web3masontoken-cb289b42-signed-shortcut-lost
format: 2
title: Web3Mason permit and delegateBySig need an owner without real code
status: confirmed
severity: INFORMATIONAL
justification: A signature from an account with real code is not asked through ERC-1271; direct approve and delegate
  are declared.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb289b4200ba390d3e13f49dc78a076539f3a044'
  name: Web3MasonToken
  code: verified
  code_url: https://etherscan.io/address/0xa78d615349cd80869c11b07de70eba56ebb6846c#code
  proxy_of: '0xa78d615349cd80869c11b07de70eba56ebb6846c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x3f2994442aee19410c5e1b6d7c48006b499963c5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: impl-slot
  storage: '0xcb289b4200ba390d3e13f49dc78a076539f3a044'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a78d615349cd80869c11b07de70eba56ebb6846c'
  says: the EIP-1967 implementation slot of this address holds the address whose source is read
  for:
  - name
- id: name
  call: '0xcb289b4200ba390d3e13f49dc78a076539f3a044'
  fn: name()(string)
  is: Web3Mason
  says: the token's name
  for:
  - what
- id: supply
  call: '0xcb289b4200ba390d3e13f49dc78a076539f3a044'
  fn: totalSupply()(uint256)
  is: 100000000000000000000000000000
  says: total supply read through this address
  for:
  - notes
- id: name-decl
  source: '0xa78d615349cd80869c11b07de70eba56ebb6846c'
  file: Web3MasonToken.sol
  has: contract Web3MasonToken is
  says: the contract declaration of the code behind this address
  line: 3784
  for:
  - name
- id: permit-head
  source: '0xa78d615349cd80869c11b07de70eba56ebb6846c'
  file: Web3MasonToken.sol
  has: function permit(
  says: permit is declared here
  line: 2170
  for:
  - what
- id: permit-body
  source: '0xa78d615349cd80869c11b07de70eba56ebb6846c'
  file: Web3MasonToken.sol
  has: ECDSAUpgradeable.recover(hash, v, r, s)
  says: the body of permit recovers the signer with the ECDSA library
  lines:
  - 2170
  - 2189
  for:
  - evidence-1
  - what
- id: permit-deadline
  source: '0xa78d615349cd80869c11b07de70eba56ebb6846c'
  file: Web3MasonToken.sol
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: permit requires the block time to be at or before the deadline argument
  line: 2179
  for:
  - notes
- id: permit-eq
  source: '0xa78d615349cd80869c11b07de70eba56ebb6846c'
  file: Web3MasonToken.sol
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the owner argument
  line: 2186
  for:
  - evidence-1
  - justification
- id: permit-act
  source: '0xa78d615349cd80869c11b07de70eba56ebb6846c'
  file: Web3MasonToken.sol
  has: _approve(owner, spender, value);
  says: permit sets the owner's allowance
  line: 2188
  for:
  - evidence-1
- id: ecrecover
  source: '0xa78d615349cd80869c11b07de70eba56ebb6846c'
  file: Web3MasonToken.sol
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with the ecrecover opcode
  line: 1748
  for:
  - evidence-1
- id: approve-head
  source: '0xa78d615349cd80869c11b07de70eba56ebb6846c'
  file: Web3MasonToken.sol
  has: function approve(address spender, uint256 amount)
  says: approve is declared here
  line: 722
  for:
  - justification
  - what
- id: approve-act
  source: '0xa78d615349cd80869c11b07de70eba56ebb6846c'
  file: Web3MasonToken.sol
  has: _approve(owner, spender, amount);
  says: approve sets an allowance for the caller
  line: 724
  for:
  - evidence-3
- id: bysig-head
  source: '0xa78d615349cd80869c11b07de70eba56ebb6846c'
  file: Web3MasonToken.sol
  has: function delegateBySig(
  says: delegateBySig is declared here
  line: 3640
  for:
  - what
- id: bysig-body
  source: '0xa78d615349cd80869c11b07de70eba56ebb6846c'
  file: Web3MasonToken.sol
  has: ECDSAUpgradeable.recover(
  says: the body of delegateBySig recovers the signer with the ECDSA library
  lines:
  - 3640
  - 3657
  for:
  - evidence-2
  - what
- id: bysig-expiry
  source: '0xa78d615349cd80869c11b07de70eba56ebb6846c'
  file: Web3MasonToken.sol
  has: 'require(block.timestamp <= expiry, "ERC20Votes: signature expired");'
  says: delegateBySig requires the block time to be at or before the expiry argument
  line: 3648
  for:
  - notes
- id: bysig-nonce
  source: '0xa78d615349cd80869c11b07de70eba56ebb6846c'
  file: Web3MasonToken.sol
  has: 'require(nonce == _useNonce(signer), "ERC20Votes: invalid nonce");'
  says: delegateBySig requires the nonce argument to equal the signer's nonce
  line: 3655
  for:
  - notes
- id: bysig-act
  source: '0xa78d615349cd80869c11b07de70eba56ebb6846c'
  file: Web3MasonToken.sol
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the recovered signer's votes
  line: 3656
  for:
  - evidence-2
- id: delegate-head
  source: '0xa78d615349cd80869c11b07de70eba56ebb6846c'
  file: Web3MasonToken.sol
  has: function delegate(address delegatee)
  says: delegate is declared here
  line: 3633
  for:
  - justification
  - what
- id: delegate-act
  source: '0xa78d615349cd80869c11b07de70eba56ebb6846c'
  file: Web3MasonToken.sol
  has: _delegate(_msgSender(), delegatee);
  says: delegate delegates the caller's votes
  line: 3634
  for:
  - evidence-3
- id: no-1271
  bytecode: '0xa78d615349cd80869c11b07de70eba56ebb6846c'
  has: 1626ba7e
  absent: true
  says: the selector of isValidSignature(bytes32,bytes) is not in the code
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xa78d615349cd80869c11b07de70eba56ebb6846c'
  has: 20c13b0b
  absent: true
  says: the legacy isValidSignature(bytes,bytes) selector is not in the code
  for:
  - what
- id: permit-ok
  call: '0xcb289b4200ba390d3e13f49dc78a076539f3a044'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x00000000000000000000000000000000000000aa'
  - 1
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0xf7d4ffd794a64bd65b7a5c7d2f0071438b682d2700c920b6ea409a39c20d0abe'
  - '0x57ea59685eeb922c0844280982472f337188b5ffe321ebc37f41c35c823acd0f'
  is: ''
  says: permit with a valid signature by a throwaway key and a far deadline returns
  for:
  - what
- id: permit-changed
  call: '0xcb289b4200ba390d3e13f49dc78a076539f3a044'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x00000000000000000000000000000000000000aa'
  - 2
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0xf7d4ffd794a64bd65b7a5c7d2f0071438b682d2700c920b6ea409a39c20d0abe'
  - '0x57ea59685eeb922c0844280982472f337188b5ffe321ebc37f41c35c823acd0f'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same call with a changed value reverts
  for:
  - what
- id: permit-other
  call: '0xcb289b4200ba390d3e13f49dc78a076539f3a044'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x00000000000000000000000000000000000000aa'
  - 1
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x8be533245a9d62ff69d86ad1417b2c90f050423e56eb44583ecefa5375ca4b6f'
  - '0x7b321cb64cb600db0de5c257e8afabb5a9de1060403ef20bfdb1a8742fd36511'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a signature by another key reverts
  for:
  - notes
- id: permit-other-stub
  call: '0xcb289b4200ba390d3e13f49dc78a076539f3a044'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x00000000000000000000000000000000000000aa'
  - 1
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x8be533245a9d62ff69d86ad1417b2c90f050423e56eb44583ecefa5375ca4b6f'
  - '0x7b321cb64cb600db0de5c257e8afabb5a9de1060403ef20bfdb1a8742fd36511'
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same call reverts the same way when the owner address holds code that returns the ERC-1271 magic value
  for:
  - justification
- id: bysig-ok
  call: '0xcb289b4200ba390d3e13f49dc78a076539f3a044'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 0
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0x7f26551386a06c2b52979217b06df75100fa3bc19d171a29dc178382c8570e14'
  - '0x644caa8bb0da7c3634d78cd52a0c85bd810ef609b7f69018d98d8694fad5e93f'
  is: ''
  says: delegateBySig with a valid signature by a throwaway key and a far expiry returns
  for:
  - what
- id: bysig-changed
  call: '0xcb289b4200ba390d3e13f49dc78a076539f3a044'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 1
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0x7f26551386a06c2b52979217b06df75100fa3bc19d171a29dc178382c8570e14'
  - '0x644caa8bb0da7c3634d78cd52a0c85bd810ef609b7f69018d98d8694fad5e93f'
  reverts_with: 'ERC20Votes: invalid nonce'
  says: the same call with a changed nonce reverts
  for:
  - what
- id: approve-call
  call: '0xcb289b4200ba390d3e13f49dc78a076539f3a044'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 1
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: true
  says: approve called from the owner's address returns true
  for:
  - notes
- id: delegate-call
  call: '0xcb289b4200ba390d3e13f49dc78a076539f3a044'
  fn: delegate(address)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: ''
  says: delegate called from the owner's address returns
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: Re138Z26xcb289b42, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: 'agree: what-2 wording: ''a changed value or nonce'' tests value only for permit and nonce only for delegateBySig
    (minor)'
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A signature from an account with real code is not asked through ERC-1271;
    direct approve and delegate are declared.; the refuter was agree, with these remarks the reader accepted as
    wording or stated limits: what-2 wording: ''a changed value or nonce'' tests value only for permit and nonce
    only for delegateBySig (minor).'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (Web3MasonToken.sol:2170-2189) recovers via ECDSAUpgradeable/ecrecover and requires signer == owner; delegateBySig recovers the signer; approve/delegate twins; no 1271 selector; permit-ok/bysig-ok return"
  claims: "e5a2f65418416c27979a3de19647f3293612c8583823402ef153eaba8c2be68e"
related: []
---

## What happens

Web3Mason lets an owner approve a spender with an ECDSA-signed permit or delegate votes with delegateBySig; approve and delegate do the same by a direct call. A permit with a valid signature returns; a changed value or nonce reverts. Neither ERC-1271 selector is in the code.

## Evidence

- [permit](https://etherscan.io/address/0xa78d615349cd80869c11b07de70eba56ebb6846c#code) recovers the signer with ECDSA and requires it to equal the owner before it sets the allowance.
- [delegateBySig](https://etherscan.io/address/0xa78d615349cd80869c11b07de70eba56ebb6846c#code) recovers the signer with ECDSA and delegates that signer's votes.
- [approve and delegate](https://etherscan.io/address/0xa78d615349cd80869c11b07de70eba56ebb6846c#code) act for the caller.

## Reviewer notes

### Mechanism

permit-body and ecrecover recover the signer; permit-eq compares it with the owner argument and permit-act sets the allowance; permit-deadline and bysig-expiry compare the block time with an argument; bysig-nonce compares the nonce argument; bysig-act delegates the recovered signer's votes. approve-act and delegate-act act for the caller. permit-ok, permit-changed, bysig-ok and bysig-changed show a valid signature returns and a changed value or nonce reverts; supply reads the total supply through this address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: no-1271 and no-1271-legacy show neither selector in the code, and permit-other-stub shows a signature by another key reverts the same way with owner code that returns the magic value.
- Ruled out: a guard on stored state that shuts permit or delegateBySig: permit-body and bysig-body hold the whole functions and permit-ok and bysig-ok return.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

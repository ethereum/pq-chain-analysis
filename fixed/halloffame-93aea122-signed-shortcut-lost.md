---
id: halloffame-93aea122-signed-shortcut-lost
format: 2
title: Signed meta-transactions stop for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A signed path that trusts ecrecover alone stops for an account with real code; the direct call stays
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x93aea122b519d4e609820e34bcf20c86a98f5dc2'
  name: HallOfFame
  code: verified
  code_url: https://etherscan.io/address/0x93aea122b519d4e609820e34bcf20c86a98f5dc2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x91c0b253308591d2fb93853447b8277e6d5bb573'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders whose accounts take real code to send setApprovalForAll and similar calls from their own account.
evidence_level: source
checks:
- id: name
  source: '0x93aea122b519d4e609820e34bcf20c86a98f5dc2'
  file: contracts/HallOfFame.sol
  line: 11
  has: contract HallOfFame is ERC721Tradable
  says: the contract's name
  for:
  - name
- id: execfn
  source: '0x93aea122b519d4e609820e34bcf20c86a98f5dc2'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 33
  has: function executeMetaTransaction(
  says: the signed entry runs a relayed call
  for:
  - what
- id: req
  source: '0x93aea122b519d4e609820e34bcf20c86a98f5dc2'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 49
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: the relayed call needs verify to pass
  for:
  - evidence-1
- id: ecrec
  source: '0x93aea122b519d4e609820e34bcf20c86a98f5dc2'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 97
  - 104
  has: signer == ecrecover(
  says: verify compares the user address with the result of ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: msgs
  source: '0x93aea122b519d4e609820e34bcf20c86a98f5dc2'
  file: contracts/ERC721Tradable.sol
  lines:
  - 376
  - 378
  has: return ContextMixin.msgSender();
  says: the caller seen by the token is the one the relay names
  for:
  - evidence-2
- id: saa
  source: '0x93aea122b519d4e609820e34bcf20c86a98f5dc2'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  lines:
  - 134
  - 139
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll acts for the caller the token sees
  for:
  - action
  - evidence-2
- id: supply
  call: '0x93aea122b519d4e609820e34bcf20c86a98f5dc2'
  fn: totalSupply()(uint256)
  is: 83
  says: 83 tokens exist
  for:
  - what
- id: valid
  call: '0x93aea122b519d4e609820e34bcf20c86a98f5dc2'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x975664CC37ab6570AaBf1751860e7266AD559247'
  - '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  - '0x52d9ce3b6305c7cdbb4a11bcafe1123c1c55b7c691ad0f0c4dfa7acb6f2d8464'
  - '0x0b7c7cb20d613de519ddb66dc2255c767220d3206a4e822e0bdf47b3246abe90'
  - 28
  is: 0x
  says: a valid signature from an account with no code is accepted
  for:
  - what
- id: bad
  call: '0x93aea122b519d4e609820e34bcf20c86a98f5dc2'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x975664CC37ab6570AaBf1751860e7266AD559247'
  - '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 27
  reverts_with: Signer and signature do not match
  says: a bad signature is refused
  for:
  - notes
- id: badstub
  call: '0x93aea122b519d4e609820e34bcf20c86a98f5dc2'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x975664CC37ab6570AaBf1751860e7266AD559247'
  - '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 27
  override:
    '0x975664cc37ab6570aabf1751860e7266ad559247':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: Signer and signature do not match
  says: the same bad signature is refused when the user address holds code that returns the ERC-1271 magic value
  for:
  - justification
  - what
- id: direct
  call: '0x93aea122b519d4e609820e34bcf20c86a98f5dc2'
  data: '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x975664cc37ab6570aabf1751860e7266ad559247'
  override:
    '0x975664cc37ab6570aabf1751860e7266ad559247':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 0x
  says: the same account, holding that code, makes the call directly with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x93aea122, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-100, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify at NativeMetaTransaction.sol:97-104 is signer == ecrecover; valid accepted, badstub refused with ERC-1271 stub, direct call from stubbed account passes."
  claims: "1c33aaf7123f2f4fa9ed6c9bdf2abc9995ab0270bdf205b95ae00165907e81fe"
related: []
---

## What happens

A relayed call runs when ecrecover returns the user's address; a user address holding code that answers ERC-1271 does not help. A valid signature from a plain account is accepted now (83 tokens exist), and the same account can make the call directly.

## Evidence

- [The signature check](https://etherscan.io/address/0x93aea122b519d4e609820e34bcf20c86a98f5dc2#code) compares the user address with the result of ecrecover.
- [A relayed call](https://etherscan.io/address/0x93aea122b519d4e609820e34bcf20c86a98f5dc2#code) acts as the signing user, so the user's own direct call does the same.

## Reviewer notes

### Mechanism

execfn runs a call as the signing user when the require in req passes; ecrec compares the user address with ecrecover's result. badstub shows a bad signature is still refused when the user address holds code that returns the ERC-1271 magic value; bad is the same call without that code. msgs and saa show the relayed call acts as the user; direct shows the user's own call needs no signature; valid shows a valid signature is accepted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: bad and badstub revert the same way, with and without the stub at the user address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

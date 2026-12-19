---
id: taxtoken-e76227d7-signed-shortcut-lost
format: 2
title: TaxToken holders whose accounts take real code lose permit signatures
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks by itself; a holder that moves to real code loses only permit, and approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe76227d70b8aa5b35a06e509030d398e4ff51e65'
  name: TaxToken
  code: bytecode
  code_url: https://etherscan.io/address/0xe76227d70b8aa5b35a06e509030d398e4ff51e65#code
  copies: 1
  upgradeable: 'no'
  admin: '0x768f8ff83e34c5e8489a48f1292da55cdf3351fa'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call, not permit, before moving a holder account to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xe76227d70b8aa5b35a06e509030d398e4ff51e65'
  fn: name()(string)
  is: TaxToken
  says: the token's name() returns TaxToken
  for:
  - name
  - what
- id: ecdsa
  bytecode: '0xe76227d70b8aa5b35a06e509030d398e4ff51e65'
  has: 60208060805f60015afa8c3d51146127ba5763ddafbaef
  says: permit staticcalls ecrecover with all gas and reverts InvalidPermit unless it returns the holder
  for:
  - evidence-1
  - justification
  - what
- id: pok
  call: '0xe76227d70b8aa5b35a06e509030d398e4ff51e65'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000000000000000005ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c1045089fa83a51a29eecdb219a7d59782d1ef844a49986b8f2369e6155db986b3270a5f91823c599834602b3bf2cc48e8c6cd644b70de3cee59ba7b3dc85300a'
  is: 0x
  says: a permit signed with ECDSA by a key-held account is accepted at the block
  for:
  - what
- id: pstub
  call: '0xe76227d70b8aa5b35a06e509030d398e4ff51e65'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000000000000000005ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c1045089fa83a51a29eecdb219a7d59782d1ef844a49986b8f2369e6155db986b3270a5f91823c599834602b3bf2cc48e8c6cd644b70de3cee59ba7b3dc85300a'
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: '0xddafbaef'
  says: a holder with real code that answers the ERC-1271 magic value is still refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0xe76227d70b8aa5b35a06e509030d398e4ff51e65'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve
  call: '0xe76227d70b8aa5b35a06e509030d398e4ff51e65'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '5'
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x631626ba7e60e01b60005260206000f3'
  is: 'true'
  says: an account with real code can approve a spender by direct call
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xe76227d70b8aa5b35a06e509030d398e4ff51e65'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token's total supply at the block
  for:
  - evidence-2
  - what
- id: selfbal
  call: '0xe76227d70b8aa5b35a06e509030d398e4ff51e65'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe76227d70b8aa5b35a06e509030d398e4ff51e65'
  is: '1000000000000000000000000000'
  says: the token contract's own balance of its token at the block
  for:
  - evidence-2
  - what
- id: owner
  call: '0xe76227d70b8aa5b35a06e509030d398e4ff51e65'
  fn: owner()(address)
  is: '0x768f8ff83e34c5e8489a48f1292da55cdf3351fa'
  says: owner() names the account that may call the owner-only functions
  for:
  - evidence-3
  - what
- id: owner-eoa
  code: '0x768f8ff83e34c5e8489a48f1292da55cdf3351fa'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-3
- id: owner-live
  nonce: '0x768f8ff83e34c5e8489a48f1292da55cdf3351fa'
  min: 80
  says: the owner account has sent transactions, so its key is in use
  for:
  - notes
- id: sweep
  call: '0x00000000000000000000000000000000000c0de1'
  data: '0x00000000'
  override:
    '0x00000000000000000000000000000000000c0de1':
      code: '0x63b2af127c60e01b5f5273e76227d70b8aa5b35a06e509030d398e4ff51e656004525f5f60245f5f73e76227d70b8aa5b35a06e509030d398e4ff51e655af1506370a0823160e01b5f523060045260205f60245f73e76227d70b8aa5b35a06e509030d398e4ff51e655afa5060205ff3'
    '0xe76227d70b8aa5b35a06e509030d398e4ff51e65':
      stateDiff:
        '0xffffffffffffffffffffffffffffffffffffffffffffffffffffffff74873927': '0x00000000000000000000000000000000000000000000000000000000000c0de1'
  is: '0x0000000000000000000000000000000000000000033b2e3c9fd0803ce8000000'
  says: with the owner slot set to a helper, emergencyWithdrawTokens sends the contract's own tokens to the owner
  for:
  - evidence-3
  - what
- id: unauth
  call: '0xe76227d70b8aa5b35a06e509030d398e4ff51e65'
  fn: emergencyWithdrawTokens(address)
  args:
  - '0xe76227d70b8aa5b35a06e509030d398e4ff51e65'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x82b42900'
  says: emergencyWithdrawTokens reverts Unauthorized for an account that is not the owner
  for:
  - evidence-3
  - what
- id: renounce
  selector: '0xe76227d70b8aa5b35a06e509030d398e4ff51e65'
  fn: renounceOwnership()
  says: the code has renounceOwnership, which the owner can call to drop ownership
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e76227d7, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only permit, dormant while the token holds its supply, reopenable only by the
    owner; direct approve remains. PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit ECDSA-only (ecdsa, pstub, no1271) beside approve for code accounts (approve); dormant state read: self balance equals supply, owner-only sweep reopens it"
  claims: "fd7b3984eb66668295680ef8985a822b5073ac529e42250617a915d1a7f8536d"
related: []
---

## What happens

TaxToken lets a holder approve a spender by ECDSA permit or by a direct approve call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps both. Permit is dormant: the contract holds its whole supply, and its owner can withdraw it to reopen permit.

## Evidence

- [permit](https://etherscan.io/address/0xe76227d70b8aa5b35a06e509030d398e4ff51e65#code) recovers the signer with ecrecover and reverts unless it is the named holder; ERC-1271 is not asked.
- [The token](https://etherscan.io/address/0xe76227d70b8aa5b35a06e509030d398e4ff51e65#code) holds a balance of its own token equal to its total supply, so no other account holds any.
- [emergencyWithdrawTokens](https://etherscan.io/address/0xe76227d70b8aa5b35a06e509030d398e4ff51e65#code) lets only the owner, an account with no code, send the contract's own tokens to the owner.

## Reviewer notes

### Mechanism

The code is unverified. permit (selector d505accf) builds the EIP-712 digest, staticcalls the ecrecover precompile with all remaining gas, and reverts InvalidPermit (ddafbaef) unless the result equals the holder named; it then sets the allowance. No ERC-1271 call exists: a holder stub with real code that returns the ERC-1271 magic value is refused, while a permit signed by a key-held account passes, and approve works for an account with real code. At the block the token contract's own balance equals the total supply, so no other account holds tokens to permit with. emergencyWithdrawTokens, callable only by the owner (others get Unauthorized), sends the contract's whole balance of a token to the owner; run on the token itself, it would hand the supply to the owner, who could then sign permits. The owner is an account with no code and a nonce of at least 80. renounceOwnership, callable by the owner, would remove that way to reopen permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder with real code: a stub answering the magic value is refused, and the isValidSignature selector is absent.
- Ruled out: a fixed gas amount for the recovery: permit forwards all remaining gas to the precompile.
- Ruled out: a live signed path today: the token contract holds its whole supply, so no holder can sign a permit until the owner withdraws it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

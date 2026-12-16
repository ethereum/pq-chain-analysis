---
id: dystovesting-232ab8c3-rotate-signer-before-migrating
format: 2
title: DystoVesting's signer key must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer key's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x232ab8c3d361e75eb8bbb115444ebc3ecb2b26b6'
  name: DystoVesting
  code: verified
  code_url: https://etherscan.io/address/0xc9c3a6caa86df81d4d51e286b67fdc55be097229#code
  proxy_of: '0xc9c3a6caa86df81d4d51e286b67fdc55be097229'
  copies: 3
  family: 391c32df251fb16289f44c38f5a7b1da
  upgradeable: 'yes'
  admin: '0x63e0d0dda97df12fc7bba0c67377a5a6c3ed973b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSignerAddress before the signer key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xc9c3a6caa86df81d4d51e286b67fdc55be097229'
  file: contracts/DystoVesting.sol
  line: 88
  has: require(signerAddress == ECDSA.recover(signedHash, signature), "Invalid signature");
  says: registration requires the stored signer to equal the ECDSA recovery of the signature
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0xc9c3a6caa86df81d4d51e286b67fdc55be097229'
  file: contracts/DystoVesting.sol
  lines:
  - 267
  - 269
  has: function setSignerAddress(address _signerAddress) public onlyOwner {
  says: the owner can replace the signer address
  for:
  - action
  - evidence-2
  - justification
- id: team
  source: '0xc9c3a6caa86df81d4d51e286b67fdc55be097229'
  file: contracts/DystoVesting.sol
  lines:
  - 127
  - 134
  has: ) public onlyOwner {
  says: initializeBeneficiaryByTeam lets the owner register a beneficiary without a signature
  for:
  - what
- id: reclaim
  source: '0xc9c3a6caa86df81d4d51e286b67fdc55be097229'
  file: contracts/DystoVesting.sol
  lines:
  - 285
  - 287
  has: token.transfer(msg.sender, token.balanceOf(address(this)));
  says: reclaimTokens lets the owner withdraw the whole token balance
  for:
  - evidence-3
- id: claim
  source: '0xc9c3a6caa86df81d4d51e286b67fdc55be097229'
  file: contracts/DystoVesting.sol
  lines:
  - 202
  - 203
  has: token.transfer(msg.sender, unlockedTokens);
  says: claim pays a beneficiary its vested tokens without a signature
  for:
  - evidence-3
- id: signer
  call: '0x232ab8c3d361e75eb8bbb115444ebc3ecb2b26b6'
  fn: signerAddress()(address)
  is: '0x1d9b16648d723d4d85d2d82d62844598e2060175'
  says: the signer key stored at the block
  for:
  - what
- id: signercode
  code: '0x1d9b16648d723d4d85d2d82d62844598e2060175'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: owner
  call: '0x232ab8c3d361e75eb8bbb115444ebc3ecb2b26b6'
  fn: owner()(address)
  is: '0xe04f63e721a19093e8e2373d01c60817f1792d90'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-2
  - justification
- id: ownerlive
  nonce: '0xe04f63e721a19093e8e2373d01c60817f1792d90'
  is: 130
  says: the owner account has sent 130 transactions
  for:
  - action
  - evidence-2
  - justification
- id: bal
  call: '0xde466831fde62e5141d49ba9d962d3fa3fae466f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x232ab8c3d361e75eb8bbb115444ebc3ecb2b26b6'
  is: '1252509126713167423041547'
  says: the proxy holds about 1,252,509 DYSTO with 18 decimals
  for:
  - evidence-3
- id: tokname
  call: '0x232ab8c3d361e75eb8bbb115444ebc3ecb2b26b6'
  fn: dystoTokenAddress()(address)
  is: '0xde466831fde62e5141d49ba9d962d3fa3fae466f'
  says: the vested token is DystoWorld (DYSTO) at this address
  for:
  - evidence-3
- id: tokname2
  call: '0xde466831fde62e5141d49ba9d962d3fa3fae466f'
  fn: symbol()(string)
  is: DYSTO
  says: the vested token's symbol is DYSTO
  for:
  - evidence-3
- id: tokname3
  call: '0xde466831fde62e5141d49ba9d962d3fa3fae466f'
  fn: name()(string)
  is: DystoWorld
  says: the vested token's name is DystoWorld
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-232ab8c3, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DystoVesting proxy: beneficiaries register a schedule only with an ECDSA signature of a stored signer
    (no code, never sent a transaction), no ERC-1271; the live owner (130 transactions) can replace it with setSignerAddress,
    register beneficiaries without a signature and reclaim the tokens, so nothing locks. Holds unpriced DYSTO, so
    whose stays empty. Migration notice, PQ-17, INFORMATIONAL. Refuter agreed; no correction.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: initializeBeneficiary requires signerAddress == ECDSA.recover (DystoVesting.sol:88), setSignerAddress (267-269) is onlyOwner; node reads signer, owner nonce 130, balance"
  claims: "29e509733a23d5fd7343e674be0582c4039d66e8b71639aef7efd04dbdb3faf9"
related: []
---

## What happens

This vesting contract lets a beneficiary register its schedule when a stored signer key signs it with ECDSA. If that key's account takes real code, registration by signature fails; an EIP-7702 delegation keeps working, and the owner can still register beneficiaries directly.

## Evidence

- [initializeBeneficiary](https://etherscan.io/address/0xc9c3a6caa86df81d4d51e286b67fdc55be097229#code) requires the stored signerAddress to equal the address recovered from the signature.
- [setSignerAddress](https://etherscan.io/address/0xc9c3a6caa86df81d4d51e286b67fdc55be097229#code) lets the owner, an account that has sent 130 transactions, replace the signer.
- The [proxy](https://etherscan.io/address/0x232ab8c3d361e75eb8bbb115444ebc3ecb2b26b6#code) holds 1,252,509 DystoWorld (DYSTO) tokens, which beneficiaries claim and the owner can reclaim.

## Reviewer notes

### Mechanism

The proxy runs DystoVesting. initializeBeneficiary (lines 68-117) hashes the caller and the schedule, wraps it as an Ethereum signed message and requires signerAddress == ECDSA.recover (line 88); it then writes the schedule if that mapping entry is empty. claim (lines 180-204) pays vested DYSTO with no signature. setSignerAddress (lines 267-269, onlyOwner) replaces the key; initializeBeneficiaryByTeam (lines 127-162, onlyOwner) registers a beneficiary without any signature. At the block the signer 0x1d9b16648d723d4d85d2d82d62844598e2060175 has no code and has sent no transaction (presumed live); the owner 0xe04f63e721a19093e8e2373d01c60817f1792d90 has no code and nonce 130. The proxy holds 1,252,509 DYSTO; reclaimTokens (lines 285-288, onlyOwner) withdraws them.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: line 88 compares only the ECDSA recovery with the stored address.
- Ruled out: a closed path: initializeBeneficiary has no pause, window or cap; its only guards are the signature and an empty schedule entry (lines 88-99).
- Ruled out: a rated issue under EIP-8151 alone: the recovery is Solidity's ecrecover through OpenZeppelin ECDSA, which forwards all gas, so no fixed gas amount.
- Ruled out: other addresses: the study's tables list two other addresses with the same proxy code, not reviewed in this row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

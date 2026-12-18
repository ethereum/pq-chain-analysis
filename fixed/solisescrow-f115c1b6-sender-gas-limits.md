---
id: solisescrow-f115c1b6-sender-gas-limits
format: 2
title: Solis escrow payments sent with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: A real payment runs out of gas under EIP-8151 at its sender's limit; the code fixes no gas amount,
  so LOW.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf115c1b6122d6014f4ce4275301af1584bbec49d'
  name: SolisEscrow
  code: verified
  code_url: https://etherscan.io/address/0xf115c1b6122d6014f4ce4275301af1584bbec49d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfd0af62946d193442420a98962eb1d0fd91eea8c'
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Re-estimate the gas limit of payAndSubmitMatter transactions under EIP-8151 instead of reusing today's estimates.
evidence_level: executed
checks:
- id: src-pay
  source: '0xf115c1b6122d6014f4ce4275301af1584bbec49d'
  file: project/contracts/SolisEscrow.sol
  line: 153
  has: _requireValidPlatformSignature(platformSig.signer, hashMatter(params), platformSig.signature);
  says: payAndSubmitMatter checks the platform signer's signature over the Matter
  for:
  - action
  - evidence-1
  - what
- id: src-usdc
  source: '0xf115c1b6122d6014f4ce4275301af1584bbec49d'
  file: project/contracts/SolisEscrow.sol
  lines:
  - 156
  - 157
  has: .receiveWithAuthorization(
  says: it then pulls the payment with USDC receiveWithAuthorization
  for:
  - evidence-1
  - what
- id: src-sigchk
  source: '0xf115c1b6122d6014f4ce4275301af1584bbec49d'
  file: project/contracts/SolisEscrow.sol
  lines:
  - 504
  - 505
  has: if (!SignatureChecker.isValidSignatureNowCalldata(signer, digest, signature)) {
  says: the signer must be an active platform signer and its signature must verify
  for:
  - evidence-1
  - what
- id: oz-ecdsa
  source: '0xf115c1b6122d6014f4ce4275301af1584bbec49d'
  file: npm/@openzeppelin/contracts@5.6.1/utils/cryptography/SignatureChecker.sol
  lines:
  - 49
  - 50
  has: ECDSA.tryRecoverCalldata(hash, signature);
  says: a signer without code is checked with ECDSA
  for:
  - what
- id: gas-all
  bytecode: '0xf115c1b6122d6014f4ce4275301af1584bbec49d'
  has: 82015282805260015afa
  says: the recovery is a STATICCALL to address 1 given GAS, no fixed amount
  for:
  - action
  - justification
- id: notpaused-src
  source: '0xf115c1b6122d6014f4ce4275301af1584bbec49d'
  file: project/contracts/SolisEscrow.sol
  line: 150
  has: external nonReentrant whenNotPaused {
  says: payments run only when the contract is not paused
  for:
  - what
- id: paused
  call: '0xf115c1b6122d6014f4ce4275301af1584bbec49d'
  fn: paused()(bool)
  args: []
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: signer-active
  call: '0xf115c1b6122d6014f4ce4275301af1584bbec49d'
  fn: platformSigners(address)(bool)
  args:
  - '0xd064c0639b98ed3720c08dcf59e000ba9fabe510'
  is: true
  says: the platform signer recovered in real payments is active
  for:
  - what
- id: signer-code
  code: '0xd064c0639b98ed3720c08dcf59e000ba9fabe510'
  is: empty
  says: the platform signer has no code at the block
  for:
  - what
- id: pause-src
  source: '0xf115c1b6122d6014f4ce4275301af1584bbec49d'
  file: project/contracts/SolisEscrow.sol
  line: 237
  has: function pause() external onlyPauser {
  says: a platform operator can pause the contract
  for:
  - what
- id: operator-src
  source: '0xf115c1b6122d6014f4ce4275301af1584bbec49d'
  file: project/contracts/SolisEscrow.sol
  line: 547
  has: return account == owner() || pausers[account];
  says: platform operators are the owner and the pausers
  for:
  - what
- id: owner
  call: '0xf115c1b6122d6014f4ce4275301af1584bbec49d'
  fn: owner()(address)
  args: []
  is: '0xfd0af62946d193442420a98962eb1d0fd91eea8c'
  says: the owner at the block
  for:
  - what
- id: threshold
  call: '0xfd0af62946d193442420a98962eb1d0fd91eea8c'
  fn: getThreshold()(uint256)
  args: []
  is: 2
  says: the owner Safe needs 2 signatures
  for:
  - what
- id: safe-owners
  call: '0xfd0af62946d193442420a98962eb1d0fd91eea8c'
  fn: getOwners()(address[])
  args: []
  is:
  - '0x4807ae51400e3f21008c452ad248b153deb79737'
  - '0x4acf159c45d87332afea1f0a882269cab86902e8'
  - '0x6df097f6a21fd50529ea084156f26083c66da214'
  says: the owner Safe has 3 owners
  for:
  - what
- id: safe-version
  call: '0xfd0af62946d193442420a98962eb1d0fd91eea8c'
  fn: VERSION()(string)
  args: []
  is: 1.4.1
  says: the owner is a Safe 1.4.1
  for:
  - what
- id: tx
  tx: '0x4977dd23a99715ad4598798510e033d485e750fd50fda64ec2b731e71808a612'
  to: '0xf115c1b6122d6014f4ce4275301af1584bbec49d'
  ok: true
  says: a real payAndSubmitMatter payment sent to this contract succeeded
  for:
  - evidence-2
  - what
- id: r-today
  replay: '0x4977dd23a99715ad4598798510e033d485e750fd50fda64ec2b731e71808a612'
  run: today
  ok: true
  says: the payment replays as sent under today's rules
  for:
  - evidence-2
  - justification
  - what
- id: r-8151
  replay: '0x4977dd23a99715ad4598798510e033d485e750fd50fda64ec2b731e71808a612'
  run: eip8151
  ok: false
  says: the same payment fails under EIP-8151 alone
  for:
  - action
  - evidence-2
  - justification
  - what
- id: usdc-bal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf115c1b6122d6014f4ce4275301af1584bbec49d'
  is: 2240000
  says: the escrow holds 2.24 USDC
  for:
  - whose
- id: accounted
  call: '0xf115c1b6122d6014f4ce4275301af1584bbec49d'
  fn: accountedBalance(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: 2240000
  says: all of it is committed to open Matters
  for:
  - whose
- id: accounted-src
  source: '0xf115c1b6122d6014f4ce4275301af1584bbec49d'
  file: project/contracts/SolisEscrow.sol
  line: 39
  has: Per-token total currently committed to unreleased or unrefunded Matters.
  says: accountedBalance is payors' money awaiting release or refund
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf115c1b6122d6014f4ce4275301af1584bbec49d'
  is: 0
  says: the escrow holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f115c1b6, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3/evidence-2/justification: the cited replay of 0x4977dd23… (today, eip8151) is not in studies/eip-8151-impact/results/replays.tsv,
    so the out-of-gas claim is unbacked; publish the run or move it to Questions.'
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Solis escrow: a real payAndSubmitMatter payment (5,334 gas to spare) runs out of gas at its sender''s
    limit under EIP-8151 alone; the code fixes no gas amount. LOW PQ-18 candidate; live (not paused, signer active).
    The refuter objected that the replay is in the dossier, not replays.tsv; resolved: tools/verify.py''s published
    record includes the shipped dossiers'' runs that reproduced the real receipt (#2322), and it re-ran those checks;
    the missing more-gas run stays the card''s open question.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: src-pay/src-sigchk/gas-all show an uncapped ecrecover in payAndSubmitMatter; r-today passes, r-8151 fails as sent; paused false and active codeless signer show the path live"
  claims: "98c4978fc811aac4886bd3901d7aafbcc8fbb455af7556d624facdb0781d3105"
related: []
---

## What happens

SolisEscrow takes a payor's USDC only with an active platform signer's signature; that signer has no code, so ECDSA checks it. At the block payments are open: not paused, signer active. A 2-of-3 Safe owner or a pauser can pause it. A real payment runs out of gas under EIP-8151 at its sender's limit.

## Evidence

- [payAndSubmitMatter](https://etherscan.io/address/0xf115c1b6122d6014f4ce4275301af1584bbec49d#code) checks the platform signature, then pulls the payment with USDC receiveWithAuthorization.
- [A real payment](https://etherscan.io/tx/0x4977dd23a99715ad4598798510e033d485e750fd50fda64ec2b731e71808a612) that succeeded on chain runs out of gas when replayed under EIP-8151 as sent.

## Reviewer notes

### Mechanism

payAndSubmitMatter (SolisEscrow.sol 146-171), behind whenNotPaused, requires msg.sender == payor, validates the params, then _requireValidPlatformSignature (503-508): the hinted signer must be active in platformSigners and SignatureChecker.isValidSignatureNowCalldata must accept the EIP-712 digest. For a signer without code that is ECDSA.tryRecoverCalldata, which reaches the ecrecover builtin (ECDSA.sol 190); the compiled call is a STATICCALL to address 1 given GAS, so the code fixes no gas amount. It then calls USDC receiveWithAuthorization for grossAmount, which checks the payor's own authorization in USDC, and records the Matter. Transaction 0x4977dd23 (block 26,381,711) from an account without code had gas limit 351,202 and used 345,868, leaving 5,334. The study's replay passes under today's rules and runs out of gas under EIP-8151 alone (no account moved to code), using the whole limit. At the block paused() is false, the only listed platform signer 0xd064...e510 is active and has no code, and the owner is a Safe 1.4.1 with threshold 2 of 3 owners; owner or pausers can pause or unpause (lines 111-113, 237-243, 546-548).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the only ecrecover is a STATICCALL to address 1 given GAS (bytecode check gas-all).
- Ruled out: a failure from code at a signer: the eip8151 run moves no account to code; the platform signer has no code at the block.
- Ruled out: the eip8151_signer_code and eip8151_signer_delegated runs revert early: SignatureChecker asks a signer with code through ERC-1271 with the full signature (SignatureChecker.sol 49-53), so they are not cited; the signer key's own notice is a separate row.
- Ruled out: holdings: the card claims none held or locked; USDC is the only token Etherscan lists as received, and balanceOf equals accountedBalance (2,240,000 units), committed to open Matters; sweepExcessToken moves only the excess.
- Ruled out: copies: the dossier lists no other address running this code.

### Questions

- No eip8151_more_gas replay is recorded for transaction 0x4977dd23a99715ad4598798510e033d485e750fd50fda64ec2b731e71808a612; that a higher gas limit makes the payment pass, and how much more gas it uses, rest on the code forwarding all gas to the recovery, not on a run.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

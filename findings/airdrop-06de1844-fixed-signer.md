---
id: airdrop-06de1844-fixed-signer
format: 2
title: DPC airdrop claims lock if the fixed signer moves to real code
status: confirmed
severity: CRITICAL
justification: Claimants need a signature from a key nobody can replace; they cannot make it vouch if it takes real
  code.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x06de1844c1c0cc6b5241a569018cbaa63ea2df1c'
  name: Airdrop
  code: verified
  code_url: https://etherscan.io/address/0x06de1844c1c0cc6b5241a569018cbaa63ea2df1c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Keep the signer free of real code while DPC is unclaimed; no function replaces it. An EIP-7702 delegation
  is safe.
evidence_level: source
checks:
- id: match
  source: '0x06de1844c1c0cc6b5241a569018cbaa63ea2df1c'
  file: browser/Airdrop.sol
  line: 89
  has: if(recoverSigner(messageHash,signature) == signer ){
  says: claim compares the recovered address with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x06de1844c1c0cc6b5241a569018cbaa63ea2df1c'
  file: browser/Airdrop.sol
  line: 124
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the address is recovered with ecrecover alone
  for:
  - evidence-1
  - what
- id: revert
  source: '0x06de1844c1c0cc6b5241a569018cbaa63ea2df1c'
  file: browser/Airdrop.sol
  lines:
  - 114
  - 116
  has: revert("invalid sign");
  says: any other recovered address reverts the claim
  for:
  - evidence-1
  - what
- id: sender
  source: '0x06de1844c1c0cc6b5241a569018cbaa63ea2df1c'
  file: browser/Airdrop.sol
  line: 94
  has: if(decodedAddress == msg.sender){
  says: the claimant named in the signed message sends the call
  for:
  - justification
  - what
  - whose
- id: ctor
  source: '0x06de1844c1c0cc6b5241a569018cbaa63ea2df1c'
  file: browser/Airdrop.sol
  line: 42
  has: signer = _signer;
  says: the constructor sets the signer
  for:
  - evidence-1
  - what
- id: pay
  source: '0x06de1844c1c0cc6b5241a569018cbaa63ea2df1c'
  file: browser/Airdrop.sol
  lines:
  - 224
  - 227
  has: token.transfer(receiver, available);
  says: the claim pays the claimant from this contract's token balance
  for:
  - what
  - whose
- id: whole
  source: '0x06de1844c1c0cc6b5241a569018cbaa63ea2df1c'
  file: browser/Airdrop.sol
  lines:
  - 12
  - 231
  has: function sendToken(address  receiver)  internal {
  says: 'whole contract: claim is the one state-changing public function; only the constructor sets signer'
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: signer
  call: '0x06de1844c1c0cc6b5241a569018cbaa63ea2df1c'
  fn: signer()(address)
  is: '0xbbd5730dff1b5aef3ebe670f12e74a4ee4ae495b'
  says: the stored signer at the block
  for:
  - evidence-2
- id: signercode
  code: '0xbbd5730dff1b5aef3ebe670f12e74a4ee4ae495b'
  is: empty
  says: the signer has no code at the block
  for:
  - evidence-2
- id: token
  call: '0x06de1844c1c0cc6b5241a569018cbaa63ea2df1c'
  fn: token()(address)
  is: '0x8e8fe3add2ab97dee73636d87d7cff113fd09746'
  says: the token paid out
  for:
  - evidence-3
  - what
- id: symbol
  call: '0x8e8fe3add2ab97dee73636d87d7cff113fd09746'
  fn: symbol()(string)
  is: DPC
  says: the token's symbol is DPC
  for:
  - evidence-3
  - what
- id: held
  call: '0x8e8fe3add2ab97dee73636d87d7cff113fd09746'
  fn: balanceOf(address)(uint256)
  args:
  - '0x06de1844c1c0cc6b5241a569018cbaa63ea2df1c'
  is: '157843988710435318320950'
  says: the contract holds about 157,843.99 DPC
  for:
  - action
  - evidence-3
  - what
- id: farmowner
  call: '0xfc8a51e6526b8c5bef60294f757dbd3e616ad6a3'
  fn: owner()(address)
  is: '0xbbd5730dff1b5aef3ebe670f12e74a4ee4ae495b'
  says: the signer also owns the farming contract this airdrop reads
  for:
  - evidence-2
- id: farm
  call: '0x06de1844c1c0cc6b5241a569018cbaa63ea2df1c'
  fn: farmingPool()(address)
  is: '0xfc8a51e6526b8c5bef60294f757dbd3e616ad6a3'
  says: the farming contract this airdrop reads
  for:
  - evidence-2
- id: badsig
  call: '0x06de1844c1c0cc6b5241a569018cbaa63ea2df1c'
  data: '0x0bfc803d000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000002f3078313131313131313131313131313131313131313131313131313131313131313131313131313131312c313030300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004114132005567b210d2639362ffb02a0a7c813f5d34a35b14089ea3f473a3c87e87780c82b82a75cd1a81a7570bd03fb5adfbef1d9db5448bd54c74e268766a3a11c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: invalid sign
  says: a claim signed by another key reverts
  for:
  - notes
- id: live
  call: '0x06de1844c1c0cc6b5241a569018cbaa63ea2df1c'
  data: '0x0bfc803d000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000002f3078313131313131313131313131313131313131313131313131313131313131313131313131313131312c313030300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004114132005567b210d2639362ffb02a0a7c813f5d34a35b14089ea3f473a3c87e87780c82b82a75cd1a81a7570bd03fb5adfbef1d9db5448bd54c74e268766a3a11c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  override:
    '0x06de1844c1c0cc6b5241a569018cbaa63ea2df1c':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  says: 'the same claim passes with the signer slot overridden to the key that signed it: the path is open'
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: real code recovers nothing unless that account's own code vouched in the transaction; EIP-7702 delegations
    recover
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: "census-01a28342, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-06de1844, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-189, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: Airdrop pays DPC on a voucher from a signer only the constructor sets; claimants send the call
    and no function replaces the key or takes the tokens out another way, so the 157,843.99 DPC it holds stays locked:
    funds-locked, unfixed third-party (the owner''s ruling of 2026-12-19). PQ-17 INFORMATIONAL. The path is live.
    The refuter agrees; the reader rounded the DPC amount to 157,844.'
- who: "reader-189"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: Airdrop pays DPC on a voucher from a signer only the constructor sets; claimants send the call and no function replaces the key or takes the toke"
  claims: "50d473c87ce84ab80cc5d59393738837a314dddf479b3859ebde69c420b09da1"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 17 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "b1e467e7ebe6aceca5851e4b8f82adca841566aa599c3bb6dc744caca0087128"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 17 checks and header facts re-ran ok, no other card covers this issue; the signer is set only in the constructor and claim is the only way out: CRITICAL by R3/R4."
  claims: "b1e467e7ebe6aceca5851e4b8f82adca841566aa599c3bb6dc744caca0087128"
related: []
---

## What happens

This airdrop pays DPC to users who send a claim signed by one key, set at deployment with no way to replace it. If that key's account takes real code, claims revert: a claimant cannot make it vouch. The unclaimed DPC then stays locked, as claiming is its only way out.

## Evidence

- [claim](https://etherscan.io/address/0x06de1844c1c0cc6b5241a569018cbaa63ea2df1c#code) recovers the signer with ECDSA and reverts unless it is the stored key, which only the constructor sets.
- The [signer](https://etherscan.io/address/0xbbd5730dff1b5aef3ebe670f12e74a4ee4ae495b) has no code and also owns the farming contract this airdrop reads.
- The airdrop still holds about 157,844 [DPC](https://etherscan.io/token/0x8e8fe3add2ab97dee73636d87d7cff113fd09746?a=0x06de1844c1c0cc6b5241a569018cbaa63ea2df1c).

## Reviewer notes

### Mechanism

claim (lines 86-117) hashes the message with the Ethereum signed-message prefix, recovers its signer with ecrecover (line 124) and reverts 'invalid sign' unless it equals signer (slot 2). The message names the claimant and the quota; the claimant must be msg.sender (line 94). sendToken (lines 214-230) then transfers the released part of the quota from the contract's DPC balance. Each later claim checks the signature again, also for a user whose quota is already stored. The constructor (line 42) sets signer; no function writes it, there is no owner and no proxy. The path is live at the block: a claim signed by a test key reverts 'invalid sign', and passes when the signer slot is overridden with that key in the call. Amended text: the claimant sends the transaction, so the signer's code does not run there to vouch, and the claimant loses.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: recoverSigner (lines 120-125) uses ecrecover alone.
- Ruled out: a direct path or a sweep: the source has no owner, setter, sweep or approval; claim is its one state-changing public function.
- Ruled out: a rated re-check of a signature others relied on: a claimant pays or deposits nothing for the signed quota, so this stays a notice.
- Ruled out: a gas amount fixed in the code: line 124 is a plain ecrecover, and in the runtime code each STATICCALL follows a GAS opcode.
- Ruled out: a dormant or closed path: there is no pause or end date, and DPC remains to be claimed.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.

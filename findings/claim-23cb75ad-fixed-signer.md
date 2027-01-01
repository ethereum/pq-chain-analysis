---
id: claim-23cb75ad-fixed-signer
format: 2
title: "Vested MOJO locks for its beneficiaries if the fixed signer takes real code"
status: confirmed
severity: CRITICAL
justification: "If the key takes real code, 32.5 million vested MOJO can't be claimed; nothing replaces the key or pays without it."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x23cb75adc58f2e9a7b3ebf4fb734e8e8d30b6846'
  name: Claim
  code: verified
  code_url: https://etherscan.io/address/0x23cb75adc58f2e9a7b3ebf4fb734e8e8d30b6846#code
  copies: 1
  upgradeable: 'no'
  admin: '0x060918a75a405c2981fa504b1bdbc611c6036fb1'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: "Pay every beneficiary the MOJO still owed before the claim signer's account takes real code; nothing replaces the signer."
evidence_level: source
checks:
- id: recover
  source: '0x23cb75adc58f2e9a7b3ebf4fb734e8e8d30b6846'
  file: contracts/Claim/Claim.sol
  line: 243
  has: if (_recover(walletAllocation, signature) != __signer) {
  says: claim reverts unless the recovered address equals the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0x23cb75adc58f2e9a7b3ebf4fb734e8e8d30b6846'
  file: contracts/Claim/Claim.sol
  line: 68
  has: address private immutable __signer;
  says: the signer is an immutable with no setter
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signerbyte
  bytecode: '0x23cb75adc58f2e9a7b3ebf4fb734e8e8d30b6846'
  has: 3cad2c29e3d480c123aa29277171f9ffffe682c8
  says: the runtime code holds the signer 0x3cad...82c8 as a constant
  for:
  - evidence-1
  - what
- id: signercode
  code: '0x3cad2c29e3d480c123aa29277171f9ffffe682c8'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: pay
  source: '0x23cb75adc58f2e9a7b3ebf4fb734e8e8d30b6846'
  file: contracts/Claim/Claim.sol
  line: 258
  has: token.safeTransfer(walletAllocation.wallet, claimableAmount);
  says: a claim pays the beneficiary's wallet
  for:
  - what
  - whose
- id: token
  call: '0x23cb75adc58f2e9a7b3ebf4fb734e8e8d30b6846'
  fn: token()(address)
  is: '0xe729b15de141944abcea3cceb8e4407ce0dafa08'
  says: the vested token is MOJO at 0xe729...fa08
  for:
  - what
- id: bal
  call: '0xe729b15de141944abcea3cceb8e4407ce0dafa08'
  fn: balanceOf(address)(uint256)
  args:
  - '0x23cb75adc58f2e9a7b3ebf4fb734e8e8d30b6846'
  is: 32459095315951929591049392
  says: the contract holds about 32.46 million MOJO
  for:
  - what
  - whose
- id: end
  call: '0x23cb75adc58f2e9a7b3ebf4fb734e8e8d30b6846'
  fn: endTimestamp()(uint256)
  is: 1729702800
  says: vesting ended on 2024-10-23
  for:
  - what
- id: paused
  call: '0x23cb75adc58f2e9a7b3ebf4fb734e8e8d30b6846'
  fn: paused()(bool)
  is: false
  says: claims are not paused
  for:
  - what
- id: withdraw
  source: '0x23cb75adc58f2e9a7b3ebf4fb734e8e8d30b6846'
  file: contracts/Claim/Claim.sol
  lines:
  - 110
  - 113
  has: token.safeTransfer(msg.sender, amount);
  says: the owner can withdraw tokens without a signature
  for:
  - action
  - justification
  - what
- id: settv
  source: '0x23cb75adc58f2e9a7b3ebf4fb734e8e8d30b6846'
  file: contracts/Claim/Claim.sol
  lines:
  - 186
  - 189
  has: totalVested = amount;
  says: the owner can set totalVested, so withdraw is not capped by it
  for:
  - action
  - what
- id: owner
  call: '0x23cb75adc58f2e9a7b3ebf4fb734e8e8d30b6846'
  fn: owner()(address)
  is: '0x060918a75a405c2981fa504b1bdbc611c6036fb1'
  says: the owner is 0x0609...6fb1
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x060918a75a405c2981fa504b1bdbc611c6036fb1'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: ownernonce
  nonce: '0x060918a75a405c2981fa504b1bdbc611c6036fb1'
  min: 10
  says: the owner has sent transactions, a live key
  for:
  - notes
- id: "who-sends"
  source: "0x23cb75adc58f2e9a7b3ebf4fb734e8e8d30b6846"
  file: "contracts/Claim/Claim.sol"
  line: 246
  has: "if (walletAllocation.wallet != msg.sender) {"
  says: "the allocation names the sender of claim: the beneficiary sends it"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
related: []
reviews:
- who: r-23cb75ad, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Claim vesting contract (verified): claim pays only when the recovered address equals an immutable
    signer (0x3cad...82c8, no code). Migration notice (PQ-17), re-rated from MEDIUM to INFORMATIONAL; not PQ-15
    because the owner (a different live key) can already pause claims or withdraw everything (after setTotalVested)
    without the signer migrating. Not paused, vesting ended 2024-10-23, holds about 32.46M unpriced MOJO. Refuter
    agreed; no corrections.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: claim reverts unless ECDSA.recover equals immutable __signer (Claim.sol:243,68); no setter or ERC-1271 path, signer code-less at block 26438999 \u2014 PQ-17 migration-notice settled by source and node checks"
  claims: "4a5e0d22b7ce9371cfa4896598b4f6ae7cdd5e52e08c3d407abdedfeeebe6bf6"
- who: "skylenet:T-01a2bd96-b4b4-77f2-bdcd-5038629a1be2, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim needs the immutable signer (code-less); beneficiaries lose the 32.46m MOJO held while the owner can withdraw only to itself via withdraw(msg.sender)."
  claims: "928438dc384b30a11b02daf082926c825e2d6755165f713d4d0e0969303912df"
---

## What happens

This contract pays vested MOJO only on an allocation signed by one key fixed in its code. If that key's account takes real code, beneficiaries can't claim any of the 32.5 million MOJO held and can't make it vouch. The owner can withdraw the tokens, but only to itself.

## Evidence

- [claim](https://etherscan.io/address/0x23cb75adc58f2e9a7b3ebf4fb734e8e8d30b6846#code) accepts an allocation only when the recovered address equals the immutable signer set at deployment.

## Reviewer notes

### Mechanism

claim (Claim.sol, lines 239-263) recovers an EIP-712 WalletAllocation signature with OpenZeppelin ECDSA.recover (line 230) and reverts unless it equals __signer (line 243), an immutable written in the constructor (lines 68, 83); the runtime code holds 0x3cad2c29e3d480c123aa29277171f9ffffe682c8, an account with no code and nonce 0. No setter exists and the contract is not a proxy. The caller must be the wallet named in the allocation (line 246); tokens go to it (line 258). The owner, an EOA, can withdraw any amount (lines 110-113) after raising totalVested with setTotalVested (lines 186-190), so the tokens are not locked. Amended text: beneficiaries send the key's signature and lose their vested tokens when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

Rated CRITICAL (#6011): the vesting has ended, so every allocation is due; the tokens leave only on the key's signature or to the owner, and no function can pay a beneficiary or change the key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: claim calls only ECDSA.recover (line 230), with no code-size branch.
- Ruled out: a closed path: paused() is false and endTimestamp is in the past, so every allocation is fully claimable; the owner can also unpause or pause.
- Ruled out: a rated signature-rechecked finding: the owner (a live EOA) can already pause claims or withdraw the tokens without the signer migrating, so migrating adds nothing that cannot already be taken back.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA, which uses the ecrecover builtin with all gas forwarded.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
- 2026-12-28: re-rated from INFORMATIONAL to CRITICAL and moved back to triage/ as a candidate, without its old reviews: users' money comes back only on the signature, and an operator's own choice to pay is no way out for them (the census's rule on #6055; #6011).

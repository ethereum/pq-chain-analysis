---
id: factorybet-78517a9e-fixed-signer
format: 2
title: Betting pool claims stop if its fixed voucher signer moves to real code
status: confirmed
severity: CRITICAL
justification: Winners send their own claims and cannot make the fixed voucher signer vouch; nothing replaces
  the signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x78517a9e0eda44742873304536071bf410628a07'
  name: FactoryBet
  code: verified
  code_url: https://etherscan.io/address/0x78517a9e0eda44742873304536071bf410628a07#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1dd76cbbf3b1e06fa0f5391cb182c50c94c74da1'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: Keep the voucher signer's account free of real code while any bet holds entry fees; the fixed key cannot
  be replaced.
evidence_level: source
checks:
- id: signer
  source: '0x78517a9e0eda44742873304536071bf410628a07'
  file: contracts/FactoryBet.sol
  lines:
  - 188
  - 190
  has: '0x81f755788e49dCe5E47c1a99369296Ff15736393'
  says: the recovered address is compared with a constant signer address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: claim
  source: '0x78517a9e0eda44742873304536071bf410628a07'
  file: contracts/FactoryBet.sol
  lines:
  - 204
  - 208
  has: require(verifySignature(_voucher, v, r, s), "signature is wrong");
  says: claim pays the voucher amount only after the signature check passes
  for:
  - action
  - evidence-1
  - what
  - whose
- id: claimant
  source: '0x78517a9e0eda44742873304536071bf410628a07'
  file: contracts/FactoryBet.sol
  lines:
  - 204
  - 208
  has: require(_voucher.user == tx.origin, "signature not match with user");
  says: only the voucher's user can send its claim, so the winner submits and the fixed signer's account cannot
    run first
  for:
  - evidence-3
  - justification
  - what
- id: participate
  source: '0x78517a9e0eda44742873304536071bf410628a07'
  file: contracts/FactoryBet.sol
  lines:
  - 131
  - 147
  has: BetArray[_betIndex].pricePool += msg.value - royalties;
  says: participants pay the entry price and the pool keeps it after royalties
  for:
  - what
  - whose
- id: create
  source: '0x78517a9e0eda44742873304536071bf410628a07'
  file: contracts/FactoryBet.sol
  line: 73
  has: function CreateFactoryBet(uint256 _betPrice) public {
  says: any address may open a new bet
  for:
  - what
- id: signercode
  code: '0x81f755788e49dce5e47c1a99369296ff15736393'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-2
  - justification
- id: signernonce
  nonce: '0x81f755788e49dce5e47c1a99369296ff15736393'
  is: 0
  says: the signer has sent no transaction
  for:
  - evidence-2
- id: notproxy
  code: '0x78517a9e0eda44742873304536071bf410628a07'
  is: contract
  bytes: 8009
  says: the contract is plain code of 8,009 bytes
  for:
  - justification
- id: betcount
  call: '0x78517a9e0eda44742873304536071bf410628a07'
  fn: betCount()(uint256)
  is: 1
  says: one bet has been created
  for:
  - what
- id: ended
  call: '0x78517a9e0eda44742873304536071bf410628a07'
  fn: getIsEnd(uint256)(bool)
  args:
  - 0
  is: true
  says: bet 0 has ended
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x78517a9e0eda44742873304536071bf410628a07'
  is: 0
  says: the contract holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-78517a9e, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-11, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FactoryBet (verified betting pool, not a Presale): claim is the only payout and needs a voucher
    whose ecrecover equals a signer fixed in the code, no ERC-1271, no setter; ecrecover gets all gas. Migration
    notice PQ-17 INFORMATIONAL, funds-locked, re-rated from HIGH. Holds 0 ETH, its one bet ended and paid out; anyone
    can open a new bet. Signer has no code. Refuter agrees; no corrections.'
- who: "reader-11"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim pays only after ecrecover equals a signer constant in the code (lines 188-190, 204-208), with no setter or proxy; the signer has no code and nonce 0; the contract holds 0 ETH and its one bet has ended. No other card covers it."
  claims: "ed5a14437ae2554297743d90c3e88c275ab860bd93b2288f34c2093df251ef00"
- who: "skylenet:T-01a29996-0694-73da-bc6d-635ac760fed2, Amazon Ergo"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim requires the voucher's user to be tx.origin, so winners send their own claims and cannot make the fixed code-constant signer vouch; no setter replaces it: third-party, as on #4180's fixed-signer cards."
  claims: "5c030bb1ee4bff431552f6bc18f5b8847587b6a91cfdb802fbe1893bfd1747a5"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 11 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "a50b5f707f512447923aa0d48096dfd3b72910733fc59c85477ddd9763a87deb"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 11 checks and header facts re-ran ok, no other card covers this issue; the signer is a constant and no owner or creator function sends ETH out: CRITICAL by R3/R4."
  claims: "a50b5f707f512447923aa0d48096dfd3b72910733fc59c85477ddd9763a87deb"
related: []
---

## What happens

This betting pool pays winners only through claim, which needs a voucher signed by one address fixed in the code. The winner sends its own claim, so the signer's account cannot run first to vouch; if it takes real code, claims stop and entry fees stay locked. The pool holds no ETH.

## Evidence

- [verifySignature](https://etherscan.io/address/0x78517a9e0eda44742873304536071bf410628a07#code) compares the recovered address with the constant 0x81f7…6393; claim requires it before paying.
- The [signer](https://etherscan.io/address/0x81f755788e49dce5e47c1a99369296ff15736393) has no code and has sent no transaction.
- [claim](https://etherscan.io/address/0x78517a9e0eda44742873304536071bf410628a07#code) requires the voucher's user to be tx.origin, so the winner sends the claim and the fixed signer's account cannot run first to vouch.

## Reviewer notes

### Mechanism

claim (FactoryBet.sol lines 193-210) requires the bet to be ended and not paused, then verifySignature (lines 179-191), which builds an EIP-712 digest of the voucher (user, amount, timestamp) and compares ecrecover with the constant 0x81f755788e49dCe5E47c1a99369296Ff15736393. It then requires the voucher's user to equal tx.origin and sends the voucher amount to tx.origin once per address. The winner therefore sends its own claim, and the fixed signer's account cannot run first in that transaction to vouch; the signer cannot send a winner's claim. participate (lines 131-147) takes the entry price, sends 10% to royalMan and keeps the rest; no other function sends ETH out. The signer is a constant in the code and the contract has no proxy or setter, so an account with real code at the signer would end all claims. At the block, betCount is 1, bet 0 is ended with a total pool of 0.75 ETH, and the contract holds 0 ETH. CreateFactoryBet is public, so the path can be used again.

### Checks

- Amended EIP-8151: the winner who loses sends claim, and the fixed signer's account cannot run first in that transaction to vouch; the signer cannot send the winner's claim (claimant), and nothing replaces the key (unfixed: third-party).
- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for the signer: verifySignature has only ecrecover (lines 188-190).
- Ruled out: a direct path: no owner or creator function sends ETH out; only participate (royalties) and claim do.
- Ruled out: path closed for good: CreateFactoryBet (line 73) is public and a creator can toggle isEnd, so new bets can open.
- Ruled out: signature-rechecked: participants pay before any voucher exists, and the signer can already refuse to sign without migrating; at the block the contract holds no ETH, so no held voucher pays anything.
- Ruled out: a fixed gas amount: the recovery is a Solidity ecrecover that forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-21: sorted under the amended EIP-8151: winners send their own claims and cannot make the fixed signer vouch, so the card stays with unfixed: third-party.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.

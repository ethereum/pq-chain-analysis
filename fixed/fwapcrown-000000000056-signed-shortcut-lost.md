---
id: fwapcrown-000000000056-signed-shortcut-lost
format: 2
title: zFWAP holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0000000000568df3573c7c4e139884f18d877b9c'
  name: FWAPCrown
  code: verified
  code_url: https://etherscan.io/address/0x0000000000568df3573c7c4e139884f18d877b9c#code
  copies: 1
  admin: '0x3561b02bb427fb5aba9af0ea005b12a49246df21'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders that permit stops once their account takes real code; approve, or a Permit2 approval, keeps
  working.
evidence_level: source
checks:
- id: permit-body
  source: '0x0000000000568df3573c7c4e139884f18d877b9c'
  file: dependencies/solady-0.1.26/src/tokens/ERC20.sol
  line: 389
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x0000000000568df3573c7c4e139884f18d877b9c'
  file: dependencies/solady-0.1.26/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all the gas
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x0000000000568df3573c7c4e139884f18d877b9c'
  file: dependencies/solady-0.1.26/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0000000000568df3573c7c4e139884f18d877b9c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0000000000568df3573c7c4e139884f18d877b9c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: approve-body
  source: '0x0000000000568df3573c7c4e139884f18d877b9c'
  file: dependencies/solady-0.1.26/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount)
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit2-allowance
  call: '0x0000000000568df3573c7c4e139884f18d877b9c'
  fn: allowance(address,address)(uint256)
  args:
  - '0x3561b02bb427fb5aba9af0ea005b12a49246df21'
  - '0x000000000022d473030f116ddee9f6b43ac78ba3'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: the token gives Permit2 an infinite allowance from any holder
  for:
  - action
- id: permit2-1271
  source: '0x000000000022d473030f116ddee9f6b43ac78ba3'
  file: src/pkgs/permit2/src/libraries/SignatureVerification.sol
  line: 43
  has: IERC1271(claimedSigner).isValidSignature(hash, signature)
  says: Permit2 asks a signer with code through ERC-1271 with the full signature
  for:
  - action
- id: supply
  call: '0x0000000000568df3573c7c4e139884f18d877b9c'
  fn: totalSupply()(uint256)
  is: 0
  says: no zFWAP exists at the block
  for:
  - what
- id: transfers-off
  call: '0x0000000000568df3573c7c4e139884f18d877b9c'
  fn: transfersEnabled()(bool)
  is: false
  says: transfers are switched off at the block
  for:
  - evidence-2
  - what
- id: gate
  source: '0x0000000000568df3573c7c4e139884f18d877b9c'
  file: src/FWAPCrown.sol
  line: 844
  has: if (!transfersEnabled || phase == Phase.DrawPending) revert TransfersDisabled();
  says: every transfer between holders reverts while transfers are off or a draw is pending
  for:
  - evidence-2
  - what
- id: transfer-hook
  source: '0x0000000000568df3573c7c4e139884f18d877b9c'
  file: dependencies/solady-0.1.26/src/tokens/ERC20.sol
  line: 258
  has: _beforeTokenTransfer(from, to, amount);
  says: transferFrom, which spends an allowance, runs the transfer gate first
  for:
  - what
- id: setter
  source: '0x0000000000568df3573c7c4e139884f18d877b9c'
  file: src/FWAPCrown.sol
  lines:
  - 230
  - 231
  has: function setTransfersEnabled(bool enabled) external onlyOwner {
  says: only the owner can turn transfers on
  for:
  - what
- id: owner
  call: '0x0000000000568df3573c7c4e139884f18d877b9c'
  fn: owner()(address)
  is: '0x3561b02bb427fb5aba9af0ea005b12a49246df21'
  says: the owner at the block
  for:
  - what
- id: owner-eoa
  code: '0x3561b02bb427fb5aba9af0ea005b12a49246df21'
  is: empty
  says: the owner is a single externally owned account
  for:
  - what
- id: owner-live
  nonce: '0x3561b02bb427fb5aba9af0ea005b12a49246df21'
  is: 110
  says: the owner account has sent transactions
  for:
  - what
- id: phase
  call: '0x0000000000568df3573c7c4e139884f18d877b9c'
  fn: phase()(uint8)
  is: 0
  says: the campaign is in its Fundraising phase
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0000000000568df3573c7c4e139884f18d877b9c'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: reward-bal
  call: '0xa0df17b5ac76ababa36e1450e2cbcd18a620c845'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000568df3573c7c4e139884f18d877b9c'
  is: 0
  says: the contract holds none of its reward token
  for:
  - notes
- id: punk-bal
  call: '0x000000000000003607fce1ac9e043a86675c5c2f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000568df3573c7c4e139884f18d877b9c'
  is: 0
  says: the contract holds no wrapped punk
  for:
  - notes
- id: deposits-open
  call: '0x0000000000568df3573c7c4e139884f18d877b9c'
  fn: depositsOpen()(bool)
  is: 'true'
  says: deposits are open at the block
  for:
  - what
- id: contrib-open
  call: '0x0000000000568df3573c7c4e139884f18d877b9c'
  fn: contributionsOpen()(bool)
  is: 'true'
  says: contributions are open at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00000000, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: deposits are open at the block (depositsOpen and contributionsOpen true), so anyone can
    mint zFWAP now by contributing ETH; the card should say so, e.g. ''It is dormant: no zFWAP exists yet, though
    anyone can mint it by contributing ETH, and transfers, which any permit allowance needs, are off until the owner,
    one account, turns them on.'' (the card was edited after this answer)'
- who: reader-94, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: zFWAP share token: permit accepts only ECDSA, no ERC-1271; a holder whose account takes real code
    keeps approve and Permit2. INFORMATIONAL PQ-19; permit dormant (transfers off until the owner key turns them
    on). The refuter objected that deposits are open, so ''no zFWAP exists'' does not make it dormant; corrected:
    the sentence now rests on the transfer switch and states that deposits are open, with checks of both flags.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover with no 1271 (ERC20.sol:448,454; selectors absent); approve stays (186); dormant state read: transfersEnabled false, owner-only setter (FWAPCrown.sol:230,844)"
  claims: "9b6b21a211b0c4510bb93d2ca2c0c4852343b4d5227aabc31300a1595e2f4037"
related: []
---

## What happens

The zFWAP share token takes an ECDSA-signed permit or a direct approve; holders whose accounts take real code lose permit, while an EIP-7702 delegation keeps working. Permit is dormant: transfers stay off until the owner, one account, turns them on; deposits are open, so anyone can mint zFWAP.

## Evidence

- [permit](https://etherscan.io/address/0x0000000000568df3573c7c4e139884f18d877b9c#code) calls the ecrecover precompile and reverts unless the result is the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x0000000000568df3573c7c4e139884f18d877b9c#code) sets the caller's allowance with no signature; every transfer reverts while transfersEnabled is false.

## Reviewer notes

### Mechanism

permit (solady ERC20.sol, line 389) checks the deadline, builds the EIP-712 digest, calls the ecrecover precompile with all gas (line 448) and reverts unless the result equals the holder (line 454), then sets the allowance. approve (line 186) sets the caller's allowance directly. The token also gives Permit2 an infinite allowance (line 172); Permit2 checks a signer with code through ERC-1271 with the full signature. transferFrom first runs _beforeTokenTransfer (line 258), which FWAPCrown overrides (line 844) to revert unless transfersEnabled is true and the phase is not DrawPending; mints and burns skip it. setTransfersEnabled (lines 230-231) is onlyOwner. zFWAP is minted only by contributions (contribute, line 276; _mint, line 367).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path in the token itself: neither isValidSignature selector is in the code.
- Ruled out: an unused address: it is not a proxy or an implementation; it is in the Fundraising phase (phase() = 0) with deposits open, and its owner is a live externally owned account (nonce 110).
- Ruled out: holdings: at the block it holds 0 ETH, 0 of its reward token 0xa0df…c845 and 0 wrapped punks; Etherscan lists no ERC-20, ERC-721 or ERC-1155 transfers to it.
- Ruled out: another signed function: no function in the source recovers a signature except permit.
- Ruled out: a rated effect: permit forwards all gas to the precompile, and nothing fails under the change unless a holder moves its account to real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

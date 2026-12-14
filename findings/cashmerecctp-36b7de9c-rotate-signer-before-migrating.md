---
id: cashmerecctp-36b7de9c-rotate-signer-before-migrating
format: 2
title: CashmereCCTP stops USDC transfers if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the admin can replace the signer first with
  setSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x36b7de9c83e4f66d6c4be5da4c04de72a4af2f1c'
  name: CashmereCCTP
  code: verified
  code_url: https://etherscan.io/address/0x36b7de9c83e4f66d6c4be5da4c04de72a4af2f1c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before the signer key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x36b7de9c83e4f66d6c4be5da4c04de72a4af2f1c'
  file: src/CashmereCCTP.sol
  lines:
  - 90
  - 92
  has: if (ecrecover(_hash, v, r, s) != signer) {
  says: the signature is recovered with ecrecover and the call reverts with InvalidSignature unless it equals the
    stored signer
  for:
  - evidence-1
  - justification
  - what
- id: signed-v1
  source: '0x36b7de9c83e4f66d6c4be5da4c04de72a4af2f1c'
  file: src/CashmereCCTP.sol
  lines:
  - 132
  - 134
  has: _verifySignature(keccak256(abi.encodePacked(_params.destinationDomain, _params.fee, _params.deadline, uint8(1))),
    _params.signature)
  says: transfer needs the signer's signature over the destination domain, fee and deadline
  for:
  - evidence-1
  - what
- id: signed-v2
  source: '0x36b7de9c83e4f66d6c4be5da4c04de72a4af2f1c'
  file: src/CashmereCCTP.sol
  lines:
  - 155
  - 157
  has: _verifySignature(keccak256(abi.encodePacked(_params.destinationDomain, _params.fee, _params.deadline, uint8(2))),
    _params.signature)
  says: transferV2 needs the same signature
  for:
  - evidence-1
  - what
- id: burn-v1
  source: '0x36b7de9c83e4f66d6c4be5da4c04de72a4af2f1c'
  file: src/CashmereCCTP.sol
  lines:
  - 142
  - 150
  has: tokenMessenger.depositForBurn(
  says: transfer pulls the caller's USDC and burns it through the CCTP TokenMessenger
  for:
  - what
- id: burn-v2
  source: '0x36b7de9c83e4f66d6c4be5da4c04de72a4af2f1c'
  file: src/CashmereCCTP.sol
  lines:
  - 165
  - 168
  has: tokenMessengerV2.depositForBurnWithHook(
  says: transferV2 pulls the caller's USDC and burns it through the CCTP TokenMessengerV2
  for:
  - what
- id: circle
  source: '0x36b7de9c83e4f66d6c4be5da4c04de72a4af2f1c'
  file: src/CashmereCCTP.sol
  lines:
  - 6
  - 7
  has: import {ITokenMessenger} from "./circle/ITokenMessenger.sol";
  says: the messenger interfaces are Circle's
  for:
  - what
- id: counter-src
  source: '0x36b7de9c83e4f66d6c4be5da4c04de72a4af2f1c'
  file: src/CashmereCCTP.sol
  line: 152
  has: emit TransferNonce(++nonce);
  says: each successful transfer raises the counter
  for:
  - evidence-3
  - what
- id: counter-src2
  source: '0x36b7de9c83e4f66d6c4be5da4c04de72a4af2f1c'
  file: src/CashmereCCTP.sol
  line: 179
  has: emit TransferNonce(++nonce);
  says: each successful transferV2 raises the counter
  for:
  - evidence-3
  - what
- id: counter-init
  source: '0x36b7de9c83e4f66d6c4be5da4c04de72a4af2f1c'
  file: src/CashmereCCTP.sol
  line: 19
  has: uint256 public nonce = 0;
  says: the counter starts at 0
  for:
  - evidence-3
  - what
- id: counter
  call: '0x36b7de9c83e4f66d6c4be5da4c04de72a4af2f1c'
  fn: nonce()(uint256)
  is: '0'
  says: 'the transfer counter is 0 at the block: no transfer has succeeded'
  for:
  - evidence-3
  - what
- id: setter
  source: '0x36b7de9c83e4f66d6c4be5da4c04de72a4af2f1c'
  file: src/CashmereCCTP.sol
  lines:
  - 116
  - 119
  has: function setSigner(address _signer) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: a holder of the default admin role replaces the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x36b7de9c83e4f66d6c4be5da4c04de72a4af2f1c'
  fn: signer()(address)
  is: '0x66a7904b1f501b58644fd941df2b1c5837b09e90'
  says: the stored signer at the block
  for:
  - what
- id: signer-eoa
  code: '0x66a7904b1f501b58644fd941df2b1c5837b09e90'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: admin-role
  call: '0x36b7de9c83e4f66d6c4be5da4c04de72a4af2f1c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x62f650c0ee84e3a1998a2eee042a12d9e9728843'
  is: true
  says: the deployer 0x62f650c0 holds the default admin role at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-eoa
  code: '0x62f650c0ee84e3a1998a2eee042a12d9e9728843'
  is: empty
  says: the admin account has no code at the block
  for:
  - evidence-2
  - justification
- id: setsigner-ok
  call: '0x36b7de9c83e4f66d6c4be5da4c04de72a4af2f1c'
  data: '0x6c19e7830000000000000000000000007829afc21c74cd7f7d0e12998f233f87cd044212'
  from: '0x62f650c0ee84e3a1998a2eee042a12d9e9728843'
  is: 0x
  says: the admin can call setSigner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsigner-other
  call: '0x36b7de9c83e4f66d6c4be5da4c04de72a4af2f1c'
  data: '0x6c19e7830000000000000000000000007829afc21c74cd7f7d0e12998f233f87cd044212'
  from: '0x7829afc21c74cd7f7d0e12998f233f87cd044212'
  reverts_with: '0xe2517d3f'
  says: an account without the admin role cannot call setSigner
  for:
  - evidence-2
- id: zero-sim
  call: '0x36b7de9c83e4f66d6c4be5da4c04de72a4af2f1c'
  data: '0xe0032ec3000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7829afc21c74cd7f7d0e12998f233f87cd044212'
  reverts_with: '0x8baa579f'
  says: a transfer whose signature recovers to zero reverts with InvalidSignature() at the block
  for:
  - evidence-1
  - what
- id: fresh-sim
  call: '0x36b7de9c83e4f66d6c4be5da4c04de72a4af2f1c'
  data: '0xe0032ec3000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000041a69ab93a4b6e5067a14d785a71c87b36442891121deb1dfc4a4b05a380ee58156c7277db45aa29ed361ce3426016b85afdcc054bc821e1bcd9ec5028be54592c1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7829afc21c74cd7f7d0e12998f233f87cd044212'
  override:
    '0x36b7de9c83e4f66d6c4be5da4c04de72a4af2f1c':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000007829afc21c74cd7f7d0e12998f233f87cd044212'
  reverts_with: Amount must be nonzero
  says: 'with a test key as signer, a transfer it signed passes the check and reaches the TokenMessenger: the signed
    path is open'
  for:
  - what
- id: no1271
  selector: '0x36b7de9c83e4f66d6c4be5da4c04de72a4af2f1c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks the signer's account through ERC-1271
  for:
  - evidence-1
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x36b7de9c83e4f66d6c4be5da4c04de72a4af2f1c'
  is: '0'
  says: the contract holds no ETH
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x36b7de9c83e4f66d6c4be5da4c04de72a4af2f1c'
  is: '0'
  says: the contract holds no USDC
  for:
  - evidence-3
- id: allow-v1
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: allowance(address,address)(uint256)
  args:
  - '0x36b7de9c83e4f66d6c4be5da4c04de72a4af2f1c'
  - '0xbd3fa81b58ba92a82136038b25adec7066af3155'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: the contract lets the TokenMessenger pull its USDC
  for:
  - notes
- id: allow-v2
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: allowance(address,address)(uint256)
  args:
  - '0x36b7de9c83e4f66d6c4be5da4c04de72a4af2f1c'
  - '0x28b5a0e9c621a5badaa536219b3a228c8168cf5d'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: the contract lets the TokenMessengerV2 pull its USDC
  for:
  - notes
- id: mt1-live
  call: '0x0a992d191deec32afe36203ad87d7d289a738f81'
  fn: paused()(bool)
  is: false
  says: the message transmitter behind the TokenMessenger is not paused
  for:
  - notes
- id: mt2-live
  call: '0x81d40f21f12a8f0e3252bccb954d722d4c464b64'
  fn: paused()(bool)
  is: false
  says: the message transmitter behind the TokenMessengerV2 is not paused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-36b7de9c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CashmereCCTP 0x36b7de9c (verified, not a proxy). transfer/transferV2 ecrecover a signature over
    destination domain, fee, deadline and version byte and revert InvalidSignature unless it equals stored signer
    0x66a7904b (no code); then they pull the caller''s USDC and burn it through Circle''s TokenMessenger/V2. No
    ERC-1271 path; zero recovery reverts (simulated). setSigner is onlyRole(DEFAULT_ADMIN_ROLE); deployer 0x62f650c0
    (no code) holds the role and can call it at block 26438999. State at 26438999: live, not paused (test-key simulation
    reaches TokenMessenger), nonce counter 0 (no transfer has succeeded), holds 0 ETH and 0 USDC, messenger transmitters
    unpaused. Rated INFORMATIONAL PQ-17 rotate-signer-before-migrating, impact liveness, whose null. The refuter
    agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned-block checks confirm both transfers require the stored ECDSA signer, the path is open, and the live admin can rotate it; balances and nonce match, with no duplicate."
  claims: "bdad6e5e1e4469d8309f8c26958250fd05c4c504b82a3de243a512ab425bb26a"
related: []
---

## What happens

CashmereCCTP burns USDC through Circle's CCTP when its stored signer has signed the destination, fee and deadline with ECDSA; no transfer has succeeded yet. If that signer's account takes real code, transfers revert until the admin sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [transfer and transferV2](https://etherscan.io/address/0x36b7de9c83e4f66d6c4be5da4c04de72a4af2f1c#code) recover the signature with ecrecover and revert unless it equals the stored signer; a zero recovery reverts.
- [setSigner](https://etherscan.io/address/0x36b7de9c83e4f66d6c4be5da4c04de72a4af2f1c#code) replaces the signer; the deployer 0x62f650c0, an account without code, holds the admin role it needs.
- [The contract](https://etherscan.io/address/0x36b7de9c83e4f66d6c4be5da4c04de72a4af2f1c#code) holds no ETH and no USDC, and its transfer counter is 0 at the block.

## Reviewer notes

### Mechanism

transfer and transferV2 run the _verifySignature modifier (lines 66-95): it splits a 65-byte signature, calls ecrecover on keccak256 of the destination domain, fee, deadline and a version byte (lines 134, 157), and reverts with InvalidSignature unless the result equals the stored signer (lines 90-92). They then check the deadline and the amount against the fee, pull the caller's USDC and burn it through Circle's TokenMessenger or TokenMessengerV2 (lines 135-179). Under EIP-8151 ecrecover returns zero when the signer's account has real code; zero is not the stored signer, so every transfer reverts. setSigner (lines 116-119, onlyRole(DEFAULT_ADMIN_ROLE)) replaces the signer; the deployer holds that role at block 26,438,999 and has no code. At that block the signer is 0x66a7904b, the transfer counter is 0, the contract holds no ETH and no USDC, both messengers' transmitters are unpaused and the USDC allowances to both messengers are unlimited.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the isValidSignature selector is not in the code; the modifier only compares the ecrecover result with the stored signer.
- Ruled out: a closed path: with a test key stored as signer, a transfer it signs passes the check and reaches Circle's TokenMessenger in a call at block 26,438,999.
- Ruled out: an unused implementation: the address is not a proxy; its constructor granted the admin role, and the signer is set at block 26,438,999.
- Ruled out: a failure with nobody migrating: ecrecover is called with all remaining gas, and a signed fee is checked when the transfer is made, not held by another party.
- Ruled out: a direct path for the same act: the contract has no transfer function without the signature; users bridging through Circle's TokenMessenger directly do so on other terms, without this contract's fee.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

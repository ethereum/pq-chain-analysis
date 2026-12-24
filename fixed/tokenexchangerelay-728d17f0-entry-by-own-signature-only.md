---
id: tokenexchangerelay-728d17f0-entry-by-own-signature-only
format: 2
title: Users whose accounts take real code can no longer swap through this relay
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the forwarder earns the fee, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x728d17f0b9aedb39ce5628739845390c7883d5c8'
  name: TokenExchangeRelay
  code: verified
  code_url: https://etherscan.io/address/0x728d17f0b9aedb39ce5628739845390c7883d5c8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell users their signed swaps fail here once their account takes real code; an EIP-7702 delegation keeps
  working.
evidence_level: source
checks:
- id: gate
  source: '0x728d17f0b9aedb39ce5628739845390c7883d5c8'
  file: contracts/TokenExchangeRelay.sol
  line: 155
  has: require(hasRole(FORWARDER_ROLE, msg.sender), "TER01");
  says: exchange refuses a sender without the forwarder role
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x728d17f0b9aedb39ce5628739845390c7883d5c8'
  file: contracts/TokenExchangeRelay.sol
  line: 171
  has: require(_verifySignature(info.from, _hash, info.sig), "TER911");
  says: exchange reverts unless the signature is the one of the user named in the swap
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x728d17f0b9aedb39ce5628739845390c7883d5c8'
  file: contracts/TokenExchangeRelay.sol
  lines:
  - 110
  - 143
  has: return recoveredAddress == signer;
  says: '_verifySignature in full: the address ecrecover returns must equal the named user; there is no ERC-1271
    branch'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pull
  source: '0x728d17f0b9aedb39ce5628739845390c7883d5c8'
  file: contracts/TokenExchangeRelay.sol
  lines:
  - 175
  - 232
  has: info.tokenSell.safeTransferFrom(info.from, address(this), totalTokens);
  says: after the check the relay pulls the user's tokens, swaps them and pays the bought token to the user
  for:
  - justification
  - what
- id: fee-to-sender
  source: '0x728d17f0b9aedb39ce5628739845390c7883d5c8'
  file: contracts/TokenExchangeRelay.sol
  lines:
  - 203
  - 208
  has: 'uint256 fee = address(this).balance; if (fee > 0) { (success, ) = payable(msg.sender).call{value: fee}(""); require(success, "TER13"); }'
  says: exchange sends the leftover ETH to msg.sender, the forwarder that sent the call
  for:
  - what
  - justification
- id: fee-tokens
  source: '0x728d17f0b9aedb39ce5628739845390c7883d5c8'
  file: contracts/TokenExchangeRelay.sol
  lines:
  - 234
  - 242
  has: 'uint256 balance = address(this).balance; if (balance > 0) { (success, ) = payable(msg.sender).call{value: balance}(""); require(success, "TER18"); } info.tokenSell.safeTransfer(msg.sender, info.tokenSell.balanceOf(address(this)));'
  says: exchange also sends the leftover token balance to the forwarder that sent the call
  for:
  - what
  - justification
- id: grant
  source: '0x728d17f0b9aedb39ce5628739845390c7883d5c8'
  file: contracts/TokenExchangeRelay.sol
  lines:
  - 145
  - 149
  has: function setupForwarders(address[] memory accounts) public onlyRole(getRoleAdmin(FORWARDER_ROLE)) {
  says: the role's admin can add forwarders
  for:
  - notes
- id: fwd1
  call: '0x728d17f0b9aedb39ce5628739845390c7883d5c8'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x3fb90a982568460bdf5505b984928e3c942db3525e60c25e39051cacec08b60f'
  - '0x120903a6244529a67d41769b0360cb0a521f4e91'
  is: true
  says: the deployer holds the forwarder role at the block
  for:
  - what
- id: fwd2
  call: '0x728d17f0b9aedb39ce5628739845390c7883d5c8'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x3fb90a982568460bdf5505b984928e3c942db3525e60c25e39051cacec08b60f'
  - '0xb7855c710986803f95bb92324c2f63b88180123a'
  is: true
  says: the sender of the June 2023 swap holds the forwarder role at the block
  for:
  - evidence-2
  - what
- id: admin
  call: '0x728d17f0b9aedb39ce5628739845390c7883d5c8'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x120903a6244529a67d41769b0360cb0a521f4e91'
  is: true
  says: the deployer holds the admin role at the block
  for:
  - notes
- id: fwd1eoa
  code: '0x120903a6244529a67d41769b0360cb0a521f4e91'
  is: empty
  says: the deployer has no code
  for:
  - notes
- id: fwd2eoa
  code: '0xb7855c710986803f95bb92324c2f63b88180123a'
  is: empty
  says: the second forwarder has no code
  for:
  - notes
- id: tx
  tx: '0xfd0f58266b0fa2b1c6f928f4a1367e5bacad78dacf239691951201accebc9d85'
  to: '0x728d17f0b9aedb39ce5628739845390c7883d5c8'
  ok: true
  says: a swap through the relay succeeded; its sender is 0xb7855c71
  for:
  - evidence-2
- id: swaplog
  logs: '0x728d17f0b9aedb39ce5628739845390c7883d5c8'
  topic: '0x368c9a743c2b63238527f0c8e8815f9a28d587f7df074b176533ec0c8f694ac7'
  from: 17491021
  to: 17491021
  topics:
  - '0x000000000000000000000000e56a59a1768ea648a753d714ad4220865311d478'
  - '0x000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7'
  count: 1
  says: that swap's Exchanged event names the signer 0xe56a59a1, not the sender, and USDT as the token sold
  for:
  - evidence-2
- id: zerox
  call: '0xdef1c0ded9bec7f1a1670819833240f027b25eff'
  fn: getFunctionImplementation(bytes4)(address)
  args:
  - '0x415565b0'
  is: '0x44a6999ec971cfca458aff25a808f272f6d492a2'
  says: the 0x proxy still has an implementation for transformERC20
  for:
  - notes
- id: no1271
  bytecode: '0x728d17f0b9aedb39ce5628739845390c7883d5c8'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - notes
- id: no1271old
  bytecode: '0x728d17f0b9aedb39ce5628739845390c7883d5c8'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector in the runtime code
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless its own code vouched; a 7702 delegation still
    recovers
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-728d17f0, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-185, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Swap relay, a sister of 0x99977d87; PQ-21, INFORMATIONAL. exchange takes the named user''s own ECDSA
    signature, and only a forwarder can send it; the relay has no direct swap. unfixed: no-vouch under the ruling
    of 2026-12-21 on #209: the signer is the one who loses, and someone else sends the checking call. The refuter
    agreed; no correction.'
- who: "reader-185"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: exchange needs FORWARDER_ROLE of its sender (155) and ecrecover equal to info.from (110-143, 171); two forwarders without code hold the role at the block, and no other function swaps."
  claims: "cf73cb5de17e5e2d39468ca7083df714359ec666aa71718032ac64bed006055b"
- who: "skylenet:T-01a2a614-a12c-70ee-b0bf-f97cb2d9384f, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the forwarder sends the call and earns the leftover ETH and tokens (checks fee-to-sender, fee-tokens), so it can call the user's wallet first and the wallet vouches for the signature."
- who: "skylenet:T-01a2a614-a12c-70ee-b0bf-f97cb2d9384f, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the forwarder earns the fee, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "f038c824f3659ab0b8461fd16f011888823bf73428de5cdf9cb5b831319fd435"
related: []
---

## What happens

This relay swaps a user's approved tokens when ecrecover returns that user for the signed swap. The forwarder sends the call and earns the leftover ETH and tokens, so it can call the user's wallet first, whose code vouches; an EIP-7702 delegation keeps working.

## Evidence

- [exchange](https://etherscan.io/address/0x728d17f0b9aedb39ce5628739845390c7883d5c8#code) requires the sender to hold the forwarder role and the signature to recover to the user named in the swap.
- [A swap from June 2023](https://etherscan.io/tx/0xfd0f58266b0fa2b1c6f928f4a1367e5bacad78dacf239691951201accebc9d85) was sent by a forwarder for another account, whose USDT it sold.

## Reviewer notes

### Mechanism

exchange (lines 154-257) checks the deadline, requires hasRole(FORWARDER_ROLE, msg.sender) (155), an allowance from info.from (164) and _verifySignature(info.from, hash, info.sig) (171). _verifySignature (110-143) recovers with ecrecover, with no gas amount set, and compares the result with info.from. The nonce then rises, the user's tokens are pulled (175), swapped through the 0x proxy, and the bought token goes to info.from (220-232). The signature is used in the call that checks it. The path has no pause; the deadline is chosen per swap. At the block the deployer 0x120903a6 and 0xb7855c71 both hold the forwarder role and have no code, and the deployer holds the admin role, so it can add forwarders with setupForwarders (145-149). The 0x proxy still has an implementation for transformERC20. The last recovery in the census is the swap of 10 USDT at block 17,491,021 (June 2023); whether the relay was used later was not established. The forwarder sends the call and earns the leftover ETH and tokens (checks fee-to-sender, fee-tokens); under the owner's sender ruling it can call the user's wallet first, whose code vouches: covered by the amended EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: _verifySignature has only ecrecover (lines 110-143) and neither isValidSignature selector is in the runtime code.
- Ruled out: a direct call that places the swap here: exchange is the only function that swaps, and it needs the signature even when the sender is the user.
- Ruled out: a user who can vouch: a user the admin makes a forwarder could send the swap itself and vouch in it; no user has that by default.
- Covered by the amended text: the forwarder sends the call and earns the leftover ETH and tokens (checks fee-to-sender, fee-tokens), so it can call the user's wallet first, whose code vouches.
- Ruled out: a closed path: two forwarders and an admin are live at the block, and the 0x proxy still answers for transformERC20.
- Ruled out: locked funds: tokens stay in the user's wallet until a swap pulls them, and the same call pays the bought token out (lines 175, 220-232).
- Ruled out: a rated issue: ecrecover gets no fixed gas amount, and no signature is checked again later.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged by the sender ruling: the forwarder earns the fee, so it calls the user's wallet first; covered, moves to fixed/.

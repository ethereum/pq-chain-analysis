---
id: tokenexchangerelay-99977d87-entry-by-own-signature-only
format: 2
title: Users whose accounts take real code can no longer swap through this relay
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a user with real code; the forwarder sends and is paid a fee in ETH, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x99977d87420657aeb3f9c6352e07ea33c9025303'
  name: TokenExchangeRelay
  code: verified
  code_url: https://etherscan.io/address/0x99977d87420657aeb3f9c6352e07ea33c9025303#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell users to make their relayed swaps before their account takes real code; exchange accepts only their
  ECDSA signature.
evidence_level: source
checks:
- id: sigcheck
  source: '0x99977d87420657aeb3f9c6352e07ea33c9025303'
  file: contracts/TokenExchangeRelay.sol
  line: 171
  has: require(_verifySignature(info.from, _hash, info.sig), "TER911");
  says: exchange requires a valid signature of info.from
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x99977d87420657aeb3f9c6352e07ea33c9025303'
  file: contracts/TokenExchangeRelay.sol
  lines:
  - 135
  - 141
  has: return recoveredAddress == signer;
  says: the ecrecover result is compared with the named user, with no other way to pass
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x99977d87420657aeb3f9c6352e07ea33c9025303'
  file: contracts/TokenExchangeRelay.sol
  line: 155
  has: require(hasRole(FORWARDER_ROLE, msg.sender), "TER01");
  says: the sender of exchange must hold the forwarder role
  for:
  - evidence-2
  - justification
  - what
- id: pull
  source: '0x99977d87420657aeb3f9c6352e07ea33c9025303'
  file: contracts/TokenExchangeRelay.sol
  line: 175
  has: info.tokenSell.safeTransferFrom(info.from, address(this), totalTokens);
  says: after the signature check the relay pulls the user's tokens
  for:
  - justification
  - what
- id: deliver
  source: '0x99977d87420657aeb3f9c6352e07ea33c9025303'
  file: contracts/TokenExchangeRelay.sol
  lines:
  - 220
  - 232
  has: info.tokenBuy.safeTransfer(info.from, tokenBuyAmount);
  says: the bought asset goes to the user in the same call
  for:
  - justification
  - what
- id: fwd-role
  call: '0x99977d87420657aeb3f9c6352e07ea33c9025303'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x3fb90a982568460bdf5505b984928e3c942db3525e60c25e39051cacec08b60f'
  - '0x75ecd35907aa9db9e9996ad39590dff12b813cde'
  is: true
  says: this account holds the forwarder role at the block
  for:
  - evidence-3
  - what
- id: fwd-eoa
  code: '0x75ecd35907aa9db9e9996ad39590dff12b813cde'
  is: empty
  says: the forwarder is an account without code, so its transaction calls exchange directly
  for:
  - what
- id: admin-role
  call: '0x99977d87420657aeb3f9c6352e07ea33c9025303'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x6d2e21bdb3724b79e4aefd750aaaf472f4a805ab'
  is: true
  says: the deployer holds the admin role, which grants the forwarder role
  for:
  - notes
- id: bad-sig
  call: '0x99977d87420657aeb3f9c6352e07ea33c9025303'
  data: '0x283217ed0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e56a59a1768ea648a753d714ad4220865311d478000000000000000000000000def1c0ded9bec7f1a1670819833240f027b25eff000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000024000000000000000000000000000000000000000000000000000000000ee6b280000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x75ecd35907aa9db9e9996ad39590dff12b813cde'
  reverts_with: TER911
  says: sent by the forwarder for a past user, a swap without a valid signature is refused at the signature check
  for:
  - evidence-1
- id: user-refused
  call: '0x99977d87420657aeb3f9c6352e07ea33c9025303'
  data: '0x283217ed0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e56a59a1768ea648a753d714ad4220865311d478000000000000000000000000def1c0ded9bec7f1a1670819833240f027b25eff000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000024000000000000000000000000000000000000000000000000000000000ee6b280000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0xe56a59a1768ea648a753d714ad4220865311d478'
  reverts_with: TER01
  says: the same call sent by the user itself is refused for lacking the forwarder role
  for:
  - evidence-2
  - what
- id: swap-tx
  tx: '0xf86a63f02c7a8271c9ec9a415fd305aaffe7fe53bd55c20baf1ccd89811b412b'
  to: '0x99977d87420657aeb3f9c6352e07ea33c9025303'
  ok: true
  says: a real transaction to the relay that succeeded
  for:
  - evidence-3
- id: swap-log
  logs: '0x99977d87420657aeb3f9c6352e07ea33c9025303'
  topic: '0x368c9a743c2b63238527f0c8e8815f9a28d587f7df074b176533ec0c8f694ac7'
  from: 16293269
  to: 16293269
  topics:
  - '0x000000000000000000000000e56a59a1768ea648a753d714ad4220865311d478'
  - '0x000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7'
  - '0x000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee'
  count: 1
  says: the relay logs one swap of this user's USDT for ETH in that block
  for:
  - evidence-3
- id: used
  call: '0x99977d87420657aeb3f9c6352e07ea33c9025303'
  fn: nonce(address)(uint256)
  args:
  - '0xe56a59a1768ea648a753d714ad4220865311d478'
  is: 1
  says: the relay accepted one signature of this user
  for:
  - evidence-3
- id: zerox
  call: '0xdef1c0ded9bec7f1a1670819833240f027b25eff'
  fn: getFunctionImplementation(bytes4)(address)
  args:
  - '0x803ba26d'
  is: '0x0e992c001e375785846eeb9cd69411b53f30f24b'
  says: the 0x proxy still runs the token-to-ETH swap function the cited transaction used
  for:
  - notes
- id: zerox2
  call: '0xdef1c0ded9bec7f1a1670819833240f027b25eff'
  fn: getFunctionImplementation(bytes4)(address)
  args:
  - '0xd9627aa4'
  is: '0xf9b30557afcf76ea82c04015d80057fa2147dfa9'
  says: the 0x proxy still runs the second swap function the cited transaction used
  for:
  - notes
- id: "pays"
  source: "0x99977d87420657aeb3f9c6352e07ea33c9025303"
  file: "contracts/TokenExchangeRelay.sol"
  line: 159
  has: "require(info.tokenFee > 0, \"TER05\");"
  says: "every swap must carry a fee"
  for:
  - what
  - justification
- id: "pays-eth"
  source: "0x99977d87420657aeb3f9c6352e07ea33c9025303"
  file: "contracts/TokenExchangeRelay.sol"
  line: 206
  has: "(success, ) = payable(msg.sender).call{value: fee}(\"\");"
  says: "the fee goes to the forwarder that sends the call, in ETH"
  for:
  - what
  - justification
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-99977d87, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-185, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Swap relay; PQ-21, INFORMATIONAL. exchange takes the named user''s own ECDSA signature, and only
    a forwarder can send it; the relay has no direct swap. unfixed: no-vouch under the ruling of 2026-12-21 on #209:
    the signer is the one who loses, and someone else sends the checking call. The refuter agreed; no correction.'
- who: "reader-185"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: exchange needs FORWARDER_ROLE of its sender (155) and ecrecover equal to info.from (171); node calls give TER911 from the live forwarder and TER01 from the user; no direct swap exists."
  claims: "8ad4f011583555e7771a9c36d094551ca4d9b4b0483cd14436d511cdd6a11aeb"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the forwarder sends the call and is paid a fee in ETH, so it calls the user's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The forwarder sends the call and is paid a fee in ETH, so by the sender ruling it can call the user's wallet first: covered."
  claims: "babfcbbecac4bfc91283959e67a055b73f604ebe672f1d3f97fad3a00e748d17"
related: []
---

## What happens

A forwarder sends a user's signed swap; the relay pulls the user's tokens, pays out the bought asset and pays the forwarder a fee in ETH. The forwarder loses that fee if the signature fails, so it can call the user's wallet first, which vouches.

## Evidence

- [exchange](https://etherscan.io/address/0x99977d87420657aeb3f9c6352e07ea33c9025303#code) reverts unless the signature recovers, with ecrecover, to the user named in the swap.
- [exchange](https://etherscan.io/address/0x99977d87420657aeb3f9c6352e07ea33c9025303#code) accepts calls from forwarders; a call sent by a past user of the relay is refused.
- [A forwarder's transaction](https://etherscan.io/tx/0xf86a63f02c7a8271c9ec9a415fd305aaffe7fe53bd55c20baf1ccd89811b412b) swaps a user's USDT for ETH with the user's signature.

## Reviewer notes

### Mechanism

exchange (lines 154-257) first requires FORWARDER_ROLE of msg.sender (line 155), then a token allowance from info.from (line 164). It hashes the swap with info.from and its nonce (getHash, lines 90-106) and requires _verifySignature(info.from, hash, sig) (line 171), which compares ecrecover with info.from (lines 135-141) and has no ERC-1271 branch. On success it raises the nonce, pulls the tokens from info.from (line 175), swaps through the 0x proxy and sends the bought asset to info.from (lines 220-232). The signature is checked in the call that uses it, and no function swaps for its caller without one. The loser is the user, whose swap reverts; its tokens stay in its own account. The sender is a forwarder: at the block 0x75ec...3cde holds the role and has no code, so its transaction calls exchange directly and the user's wallet has not run before the check. The path is live at the block: from that forwarder, a call for a past user passes the role and allowance checks and stops at TER911, the signature check. The forwarder sends the call and is paid a fee in ETH, so it loses by a failure and can call the user's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for users with code: _verifySignature (lines 110-143) has none.
- Ruled out: a direct call for the same act: the state-changing functions are exchange, setupForwarders, topup (sends the forwarder's own ETH) and the role functions. A user can still trade its tokens elsewhere, outside this relay.
- Ruled out: the user sending exchange itself: refused with TER01. The role admin (0x6d2e...05ab, live at the block) could grant a user's account the role, or name a forwarder contract that calls the user's wallet first; neither is how the forwarder read here works.
- Ruled out: a closed path: a forwarder and the role admin hold their roles, and the 0x proxy still has an implementation for the two swap functions the cited transaction used.
- Ruled out: locked funds: the relay pulls tokens and pays the user in one call; it keeps no user balance.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.

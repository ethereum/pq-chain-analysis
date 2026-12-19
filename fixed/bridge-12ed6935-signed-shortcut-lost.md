---
id: bridge-12ed6935-signed-shortcut-lost
format: 2
title: RSK Token Bridge gasless claims stop for recipients with real code
status: confirmed
severity: INFORMATIONAL
justification: 'Only a recipient that moves its account to real code is hit: it loses claimGasless, and ETH claims
  send it 2,300 gas.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x12ed69359919fc775bc2674860e8fe2d2b6a7b5d'
  name: Bridge
  project: rsk
  code: verified
  code_url: https://etherscan.io/address/0x9f29f9bda2052884d39f0f032b68aaa14fc363d8#code
  proxy_of: '0x9f29f9bda2052884d39f0f032b68aaa14fc363d8'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe4d351911a6d599f91a3db1843e2ecb0f851e7e6'
value:
  usd: 836103
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Tell recipients to claim ETH crossings before their account takes real code and to use claim for tokens;
  a delegation keeps both.
evidence_level: source
checks:
- id: rsk
  source: '0x9f29f9bda2052884d39f0f032b68aaa14fc363d8'
  file: Bridge.sol
  lines:
  - 1607
  - 1612
  has: '"RSK Token Bridge",'
  says: the verified source names the bridge's signing domain RSK Token Bridge
  for:
  - project
  - what
- id: ecdsa
  source: '0x9f29f9bda2052884d39f0f032b68aaa14fc363d8'
  file: Bridge.sol
  line: 1750
  has: address recoveredAddress = ecrecover(digest, _v, _r, _s);
  says: claimGasless recovers the signature with ecrecover; there is no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: named
  source: '0x9f29f9bda2052884d39f0f032b68aaa14fc363d8'
  file: Bridge.sol
  line: 1751
  has: 'require(_claimData.to != address(0) && recoveredAddress == _claimData.to, "Bridge: INVALID_SIGNATURE");'
  says: the recovered address must be the transfer's recipient
  for:
  - evidence-1
  - justification
  - what
- id: fee
  source: '0x9f29f9bda2052884d39f0f032b68aaa14fc363d8'
  file: Bridge.sol
  lines:
  - 1753
  - 1758
  has: _relayer,
  says: claimGasless pays the recipient and gives the signed fee to the relayer
  for:
  - what
- id: claim
  source: '0x9f29f9bda2052884d39f0f032b68aaa14fc363d8'
  file: Bridge.sol
  lines:
  - 1690
  - 1700
  has: _claimData.to,
  says: claim pays the same transfer to its recipient, with no signature and no caller check
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: fallback
  source: '0x9f29f9bda2052884d39f0f032b68aaa14fc363d8'
  file: Bridge.sol
  line: 1704
  has: 'require(_msgSender() == senderAddresses[_claimData.transactionHash],"Bridge: invalid sender");'
  says: claimFallback lets the original sender claim the transfer back to itself
  for:
  - notes
- id: accept
  source: '0x9f29f9bda2052884d39f0f032b68aaa14fc363d8'
  file: Bridge.sol
  line: 1629
  has: 'require(_msgSender() == federation, "Bridge: Not Federation");'
  says: acceptTransfer checks only that the caller is the federation, not a signature
  for:
  - notes
- id: eth-pay
  source: '0x9f29f9bda2052884d39f0f032b68aaa14fc363d8'
  file: Bridge.sol
  line: 1847
  has: _receiver.transfer(receivedAmount);
  says: WETH crossings are paid out in ETH with a 2,300-gas transfer on both claim paths
  for:
  - notes
- id: deposit
  source: '0x9f29f9bda2052884d39f0f032b68aaa14fc363d8'
  file: Bridge.sol
  line: 1867
  has: IERC20(tokenToUse).safeTransferFrom(sender, address(this), amount);
  says: users' tokens enter the bridge when they cross them
  for:
  - evidence-3
  - whose
- id: gasless-sel
  selector: '0x9f29f9bda2052884d39f0f032b68aaa14fc363d8'
  fn: claimGasless((address,uint256,bytes32,bytes32,uint32),address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed implementation has claimGasless
  for:
  - what
- id: direct-claim
  call: '0x12ed69359919fc775bc2674860e8fe2d2b6a7b5d'
  data: '0xb50277bb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Bridge: Tx not crossed'
  says: 'a plain address calling claim passes straight to the transfer check: claim has no caller or signature check'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0x12ed69359919fc775bc2674860e8fe2d2b6a7b5d'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused
  for:
  - evidence-3
- id: upgrading
  call: '0x12ed69359919fc775bc2674860e8fe2d2b6a7b5d'
  fn: isUpgrading()(bool)
  is: false
  says: the bridge is not in its upgrading mode
  for:
  - evidence-3
- id: version
  call: '0x12ed69359919fc775bc2674860e8fe2d2b6a7b5d'
  fn: version()(string)
  is: v3
  says: the bridge runs Bridge v3
  for:
  - notes
- id: impl
  storage: '0x12ed69359919fc775bc2674860e8fe2d2b6a7b5d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000009f29f9bda2052884d39f0f032b68aaa14fc363d8'
  says: the proxy runs the Bridge implementation read here
  for:
  - what
- id: owner
  call: '0x12ed69359919fc775bc2674860e8fe2d2b6a7b5d'
  fn: owner()(address)
  is: '0x040007b1804ad78a97f541bebed377dcb60e4138'
  says: the bridge's owner is its own, not the other RSK bridge's
  for:
  - notes
- id: federation
  call: '0x12ed69359919fc775bc2674860e8fe2d2b6a7b5d'
  fn: getFederation()(address)
  is: '0x5e29c223d99648c88610519f96e85e627b3abe17'
  says: the federation that may call acceptTransfer
  for:
  - notes
- id: fed-impl
  storage: '0x5e29c223d99648c88610519f96e85e627b3abe17'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000005631a6ac95b6bde690807085aaa70e3b2d9d76c5'
  says: the federation is a proxy of implementation 0x5631a6ac95b6bde690807085aaa70e3b2d9d76c5
  for:
  - notes
- id: fed-version
  call: '0x5e29c223d99648c88610519f96e85e627b3abe17'
  fn: version()(string)
  is: v2
  says: the federation runs Federation v2
  for:
  - notes
- id: fed-vote
  selector: '0x5631a6ac95b6bde690807085aaa70e3b2d9d76c5'
  fn: voteTransaction(address,address,address,uint256,bytes32,bytes32,uint32)
  says: federation members vote on a transfer by calling voteTransaction
  for:
  - notes
- id: fed-norecover
  bytecode: '0x5631a6ac95b6bde690807085aaa70e3b2d9d76c5'
  has: 5afa
  absent: true
  says: the federation implementation has no GAS STATICCALL sequence, the way its compiler calls the ecrecover precompile
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x12ed69359919fc775bc2674860e8fe2d2b6a7b5d'
  is: '793347983050'
  says: the bridge holds 793,347.98 USDT, its largest priced holding
  for:
  - evidence-3
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x12ed69359919fc775bc2674860e8fe2d2b6a7b5d'
  is: '0'
  says: the bridge holds no ETH
  for:
  - evidence-3
- id: other-card
  storage: '0x0fa0b4cc33d5a4f0ed073ca7f88259ab75c7a98b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000006ad5df630fad2275da80037bed18d7713e175aba'
  says: the other RSK bridge, filed separately, runs another implementation
  for:
  - notes
- id: other-owner
  call: '0x0fa0b4cc33d5a4f0ed073ca7f88259ab75c7a98b'
  fn: owner()(address)
  is: '0x319b64a5ebee44d270d79b5bd478f8e0aa28d182'
  says: the other RSK bridge has another owner
  for:
  - notes
- id: other-fed
  call: '0x0fa0b4cc33d5a4f0ed073ca7f88259ab75c7a98b'
  fn: getFederation()(address)
  is: '0x18a6d00b2e7fe50c7cbdd3ed9b2fc00a6630e7e2'
  says: the other RSK bridge has another federation
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - what
- id: eth-transfer
  source: '0x9f29f9bda2052884d39f0f032b68aaa14fc363d8'
  file: Bridge.sol
  lines:
  - 1845
  - 1849
  has: _receiver.transfer(receivedAmount);
  says: a WETH crossing is paid in ETH only by a 2,300-gas transfer, whichever claim path runs
  for:
  - justification
  - what
- id: weth-set
  call: '0x12ed69359919fc775bc2674860e8fe2d2b6a7b5d'
  fn: wrappedCurrency()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the bridge's wrapped currency is WETH
  for:
  - what
- id: weth-known
  call: '0x12ed69359919fc775bc2674860e8fe2d2b6a7b5d'
  fn: knownTokens(address)(bool)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: true
  says: WETH has crossed, so its crossings back are paid through _claimCrossBackToToken
  for:
  - what
- id: weth-held
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x12ed69359919fc775bc2674860e8fe2d2b6a7b5d'
  is: '4990000000000000'
  says: the bridge holds 0.00499 WETH of users' crossed ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-12ed6935, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2 / justification: ''loses only the gasless path'' and ''claim stays open to it'' are false
    for ETH crossings. WETH is this bridge''s wrappedCurrency and a known token, and the bridge holds 0.00499 WETH.
    claim, claimGasless and claimFallback all pay ETH by _receiver.transfer (2,300 gas, lines 1845-1849). A recipient
    whose new code needs more gas than that to receive loses claim too. The card should say that token crossings
    keep claim, and that ETH crossings are paid with a 2,300-gas transfer whi (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review: the main RSK Token Bridge (EIP-1967 proxy of Bridge v3 0x9f29...63d8; owner
    0x0400...4138, federation 0x5e29...be17; ~$836k of users'' crossed tokens, 793,347.98 USDT; not paused). claimGasless
    pays only if ecrecover returns the recipient (no ERC-1271); claim makes the same payment with no signature or
    caller check (all 8 recent claims used claim). The federation only calls acceptTransfer and recovers no signature.
    INFORMATIONAL PQ-19 notice. Refuter disagreed on impact; the reader agreed and corrected: WETH is the bridge''s
    wrapped currency and every claim of an ETH crossing pays by a 2,300-gas transfer (lines 1845-1849), so by the
    migration-notice rule (AGENTS.md 239-240) impact is funds-locked; what-2, justification, action and ruled_out
    now say so (token crossings keep claim), with the refuter''s checks added. Resubmitted ACCEPTED.'
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the recipient sends claim itself (no signature), so its code runs first and warms it for the 2,300-gas transfer; claimGasless works again when the relayer calls the recipient's wallet first, whose code vouches for the signature."
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card holds: the source's EIP-712 domain names RSK Token Bridge, backing project rsk, and every check re-ran at the block; the only change is adding project to the rsk check's for list."
  claims: "d46558fb80df8148adeb7cb11a991eef355700d220530429ec35861566765b5a"
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recipient sends claim itself (no signature), so its code runs first and warms it for the 2,300-gas transfer"
  claims: "d46558fb80df8148adeb7cb11a991eef355700d220530429ec35861566765b5a"
related: []
---

## What happens

This RSK Token Bridge pays crossed transfers through claim, which anyone may call for the recipient, or claimGasless, which pays a relayer on the recipient's ECDSA signature. A recipient with real code loses claimGasless; ETH crossings pay it by a 2,300-gas transfer its code may refuse.

## Evidence

- [claimGasless](https://etherscan.io/address/0x9f29f9bda2052884d39f0f032b68aaa14fc363d8#code) recovers the signature with ecrecover and requires it to be the recipient's; there is no ERC-1271 branch.
- [claim](https://etherscan.io/address/0x9f29f9bda2052884d39f0f032b68aaa14fc363d8#code) pays the same transfer to its recipient with no signature; a plain address calling it reaches the transfer check.
- The [bridge](https://etherscan.io/address/0x12ed69359919fc775bc2674860e8fe2d2b6a7b5d#code) is not paused and holds about $836k of users' crossed tokens, its largest 793,347.98 USDT.

## Reviewer notes

### Mechanism

The proxy delegates to Bridge v3 at 0x9f29f9bda2052884d39f0f032b68aaa14fc363d8 (implementation slot and version() read at the block). A transfer is first accepted by the federation (acceptTransfer, lines 1620-1664: the caller must be the federation, line 1629; the bridge checks no federation signature). claimGasless (1738-1760) builds an EIP-712 digest over the recipient, amount, transaction hash, relayer, fee, the recipient's nonce and a deadline, calls ecrecover and requires the result to equal _claimData.to, then calls _claim, which pays the recipient and the relayer's fee. claim (1690-1700) calls the same _claim for the same recipient with no signature and no caller check, and claimFallback (1702-1712) lets the original sender take the transfer back. A recipient whose account has real code makes ecrecover return nothing, so only claimGasless fails; claim still pays it, sent by the recipient or by anyone.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for recipients with code: claimGasless only calls ecrecover (lines 1750-1751).
- Ruled out: no direct path: claim (lines 1690-1700) pays the same recipient without a signature; called from a plain address it reverts only at the transfer check (Tx not crossed).
- Ruled out: a federation signature: acceptTransfer checks only the caller (line 1629); the federation 0x5e29c223d99648c88610519f96e85e627b3abe17 is a contract (Federation v2 at implementation 0x5631a6ac95b6bde690807085aaa70e3b2d9d76c5) whose members vote by calling voteTransaction, and its implementation has no GAS STATICCALL sequence, so it recovers no signature.
- Ruled out: a gas break with nobody migrating: ecrecover gets all remaining gas; the dossier lists no replay.
- Ruled out: an unused copy: the bridge holds about $836k of priced tokens (793,347.98 USDT the largest), is not paused and not in its upgrading mode.
- Ruled out: consistency with the filed card for the other RSK Token Bridge 0x0fa0b4cc33d5a4f0ed073ca7f88259ab75c7a98b (INFORMATIONAL notice): this proxy runs another implementation, 0x9f29f9bda2052884d39f0f032b68aaa14fc363d8, with the same claim, claimGasless and claimFallback logic, its own owner 0x040007b1804ad78a97f541bebed377dcb60e4138 and its own federation; the rating and action are the same.
- Ruled out: the 2,300-gas ETH payment (refuter, reader's correction): WETH is the wrapped currency and every claim of an ETH crossing pays by transfer (lines 1845-1849), so a recipient whose new code needs more than 2,300 gas cannot receive it: impact funds-locked by the migration-notice rule (AGENTS.md 239-240); token crossings keep claim.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.

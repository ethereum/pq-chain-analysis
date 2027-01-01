---
id: bridgemintertimelock-fde0ba8e-sender-gas-limits
format: 2
title: Bridge calls to this timelock run out of gas as signature checks cost more
status: candidate
severity: LOW
justification: A real bridge call used 102,458 of its 107,563 gas limit, and the change adds 6,200, so it runs out
  of gas as sent.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314'
  name: BridgeMinterTimeLock
  code: verified
  code_url: https://etherscan.io/address/0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314#code
  copies: 6
  family: '4e1d6ba204b08c3a231d07c224161c29'
  upgradeable: 'no'
  admin: '0xe933a6555cd5a1ba4cc0902691396e91893737f4'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: 'Re-estimate the gas limits of bridge calls under EIP-8151: this call used 102,458 of its 107,563 limit
  and the change adds 6,200 gas.'
evidence_level: source
checks:
- id: bridge-sigs
  source: '0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314'
  file: contracts/bridge/BridgeMinterTimeLock.sol
  lines:
  - 118
  - 119
  has: require(checkEncoding(approvedMessage, messageHash, hashToVerify, approver), "Invalid signature from approver");
  says: bridge checks one signature against the approver and one against the notary
  for:
  - evidence-1
  - what
- id: recover
  source: '0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314'
  file: contracts/bridge/BridgeMinterTimeLock.sol
  line: 176
  has: address signer = ecrecover(hash, v, r, s);
  says: each signature is recovered with the ecrecover builtin, given all the gas the call has left
  for:
  - action
  - evidence-1
  - what
- id: mint
  source: '0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314'
  file: contracts/bridge/BridgeMinterTimeLock.sol
  line: 122
  has: ERC20(tokenAddress).mint(sender, bridgedAmount);
  says: when both signatures match it mints the bridged amount to the sender named in the call
  for:
  - evidence-1
  - what
  - whose
- id: approver-key
  call: '0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314'
  fn: approver()(address)
  is: '0x5cfd89fb65639896839490ec4238ed6f3ffb446a'
  says: the approver the code compares against is 0x5cfd at the block
  for:
  - notes
- id: notary-key
  call: '0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314'
  fn: notary()(address)
  is: '0x2c46ac56207177239b2f4d52ac7126abc1763944'
  says: the notary the code compares against is 0x2c46 at the block
  for:
  - notes
- id: approver-code
  code: '0x5cfd89fb65639896839490ec4238ed6f3ffb446a'
  is: empty
  says: the approver's account holds no code, so a recovery still returns it under the change
  for:
  - evidence-3
- id: notary-code
  code: '0x2c46ac56207177239b2f4d52ac7126abc1763944'
  is: empty
  says: the notary's account holds no code, so a recovery still returns it under the change
  for:
  - evidence-3
- id: tx
  tx: '0x941486a3ef00ca5525d0a4b75beff01949e8b83b31b2bcaf79e7c30b06f774f0'
  to: '0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314'
  ok: true
  says: a real bridge call to this address succeeded at a 107,563 gas limit, using 102,458
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender-code
  code: '0xcfc49a9e2d260ee25d25096fb34266ddd6fec6b0'
  is: empty
  says: the cited call's sender is an account without code, calling this contract directly
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 makes a cold successful recovery cost 3,100 gas more, 200 more when warm
  for:
  - action
  - evidence-3
  - justification
  - what
- id: token
  call: '0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314'
  fn: tokenAddress()(address)
  is: '0x1223334444a7466fbf985b14e1f4edaf3883bca6'
  says: the token it mints is 0x1223 at the block
  for:
  - notes
- id: token-issuer
  storage: '0x1223334444a7466fbf985b14e1f4edaf3883bca6'
  slot: 2
  is: '0x000000000000000000000012fde0ba8edbb3b4350280e6ba5b3621b8d3501314'
  says: the token's issuer is this contract, with decimals 18 packed beside it
  for:
  - whose
- id: mint-allowed
  call: '0x1223334444a7466fbf985b14e1f4edaf3883bca6'
  fn: mint(address,uint256)()
  args:
  - '0x7cf021892546c681e5876e22194078ec1b21c069'
  - 1
  from: '0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314'
  is: 0x
  says: a mint called from this contract succeeds at the block, so the bridge path is live
  for:
  - notes
- id: not-bridging
  storage: '0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314'
  slot: 0
  is: '0x000000000000000000000000e933a6555cd5a1ba4cc0902691396e91893737f4'
  says: slot 0 holds the owner with a zero re-entrancy flag above it, so bridge() is not stuck
  for:
  - notes
- id: no-1271
  selector: '0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 path that would ask a signer with code
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314'
  is: 0
  says: the contract itself holds no ETH; what is at stake is the mints it makes for bridge users
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fde0ba8e, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: BridgeMinterTimeLock, verified source: the real bridge call 0x941486a3 (block 26,432,076, limit 107,563,
    used 102,458) makes two cold ecrecover checks that EIP-8151 raises by 3,100 each; the eth_call bisect at block
    26,432,075 needs 107,428 of the limit, so the true margin is 135 gas (107,563 - 107,428) while the receipt alone leaves 5,105 spare and 6,200 exceeds that by 1,095 and even two warm recoveries would break
    it. The path is live: GROW records this contract as its issuer (slot 2), a mint called from it succeeds at the
    block, and a second bridge call succeeded 1,396 blocks before. Both recoveries are cold (empty access list,
    neither signer is the caller or callee, no external call precedes lines 118-119). No check kind re-reads gas
    and no run of 0x941486a3 is in the published record or the dossier, so the card is a candidate with that under
    Questions and the figures rest on the receipt and the bisect. Both signers hold no code, so this is gas only
    and the signer-migration notice is a separate card. The refuter agreed. LOW, liveness.'
- who: "reader-62"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The cited bridge call used 102,458 of a 107,563 limit and makes two cold ecrecover checks, so the change's 6,200 gas exceeds the 135-gas margin the bisect shows."
  claims: "dde64e3cbb8e39fa6bf4339c39346794da88870c5b0d11f8b8c1fc2be153b963"
related: []
---

## What happens

This timelock mints a bridged amount once its approver and notary sign, recovering each signature with ecrecover. A real bridge call to this contract set a 107,563 gas limit and used 102,458. Under the change each of the two recoveries costs 3,100 gas more, so the call runs out of gas as sent.

## Evidence

- [bridge](https://etherscan.io/address/0xfde0ba8edbb3b4350280e6ba5b3621b8d3501314#code) recovers both signatures with ecrecover, given all the gas left, then mints to the sender named in the call.
- [This bridge call](https://etherscan.io/tx/0x941486a3ef00ca5525d0a4b75beff01949e8b83b31b2bcaf79e7c30b06f774f0) set a 107,563 gas limit and used 102,458.
- [The approver](https://etherscan.io/address/0x5cfd89fb65639896839490ec4238ed6f3ffb446a) and the notary hold no code, so their signatures still recover and only the extra gas stops the call.

## Reviewer notes

### Mechanism

bridge (BridgeMinterTimeLock.sol 109-126) takes a sender, an amount, a nonce, a message hash and two signatures. checkEncoding (129-136) compares each recovered address with the immutable approver (line 118) and notary (line 119); tryRecover (165-182) calls ecrecover at line 176 with no gas amount set, so the precompile gets all the gas left; then bridge mints on tokenAddress (line 122). Both signers hold no code at the block, so EIP-8151 still returns them and only the price changes: 3,100 more per cold recovery. The cited call 0x941486a3 (block 26,432,076) has an empty access list, is sent by an account without code straight to this address, and touches neither signer before its recovery, so both recoveries are cold: 6,200 more. It succeeded at a 107,563 gas limit, using 102,458. At block 26,432,075, with the same sender and calldata, the least limit that passes is 107,428 by eth_call bisect, 135 below what was sent. No more-gas replay of it is in the record, so that a higher limit carries the call rests on line 176 forwarding all gas. The token 0x1223 (GROW) records this contract as its issuer (slot 2) and owner (slot 0), and a mint from here succeeds at the block, so the path is live, not dormant.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: line 176 is a plain ecrecover with no gas amount, and the same call passes today at 107,428, so the sender's limit decides.
- Ruled out: an ERC-1271 path for a signer with code: the code has no isValidSignature selector, and both signers are accounts without code at the block.
- Ruled out: the bridge path being closed or stuck: the token's issuer is this contract at the block, a mint called from here succeeds, and the re-entrancy flag in slot 0 is clear.
- Ruled out: another account's transaction or a wallet step that checks the same signer: 0x941486a3 is sent by an account without code straight to this address, and its calldata is this contract's bridge call.
- Ruled out: the signers' migration notice: a signer whose account takes real code stops minting, which is a separate finding on this contract and is not folded here.

### Questions

- The published replay record (studies/eip-8151-impact/results/replays.tsv) holds no run of 0x941486a3, neither under EIP-8151 nor with 300,000 more gas, so whether its 107,563 limit runs out is worked out from the receipt (102,458 used) and the change's 6,200, not re-run. A replay of that transaction would settle the card.
- No check kind pins a gas limit: the 107,563 limit and the 102,458 used are fields of the cited transaction and its receipt, and the 107,428 least limit that passes today comes from an eth_call bisect at block 26,432,075, so a re-runner reads them from the node rather than from a check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.

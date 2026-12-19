---
id: saclienterc20-b40078c3-own-signature-only-exit
format: 2
title: Stealth balances lock if their address takes real code before withdrawing
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a stealth address moves to real code first; its balance then waits on an owner upgrade.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb40078c3871dcf6757e92f5369019fa20bf2bc15'
  name: SAClientERC20
  code: verified
  code_url: https://etherscan.io/address/0x3ea5eaaa2727a38f2a16151e8b85017f966e4656#code
  proxy_of: '0x3ea5eaaa2727a38f2a16151e8b85017f966e4656'
  copies: 1
  upgradeable: 'yes'
  admin: '0x0e46e654dc33f86bd9ee9b103a1bd3afdcc8d7de'
value:
  usd: 258
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Tell stealth-address holders to move their balance out before that address takes real code, or upgrade to
  accept ERC-1271.
evidence_level: source
checks:
- id: recover
  source: '0x3ea5eaaa2727a38f2a16151e8b85017f966e4656'
  file: contracts/SAClientERC20.sol
  line: 228
  has: address addressRecover = ecrecover(hash, relayerRequest.v, relayerRequest.r, relayerRequest.s);
  says: the request's signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: sig
  source: '0x3ea5eaaa2727a38f2a16151e8b85017f966e4656'
  file: contracts/SAClientERC20.sol
  line: 229
  has: require(addressRecover == relayerRequest.saSrc && addressRecover != address(0), "Fail to verify signature");
  says: the recovered address must be the stealth address whose balance pays
  for:
  - action
  - evidence-1
  - justification
  - what
- id: credit
  source: '0x3ea5eaaa2727a38f2a16151e8b85017f966e4656'
  file: contracts/SAClientERC20.sol
  line: 167
  has: saAccount[saDest][token].balance += amount;
  says: deposits are credited to the stealth address named by the sender
  for:
  - what
  - whose
- id: debit
  source: '0x3ea5eaaa2727a38f2a16151e8b85017f966e4656'
  file: contracts/SAClientERC20.sol
  lines:
  - 199
  - 201
  has: _verifySASig(relayerRequest, ACTION_SAtoEOA);
  says: the withdrawal to a normal address first verifies the stealth address's signature
  for:
  - what
- id: not-paused
  call: '0xb40078c3871dcf6757e92f5369019fa20bf2bc15'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: admin-slot
  storage: '0xb40078c3871dcf6757e92f5369019fa20bf2bc15'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000e46e654dc33f86bd9ee9b103a1bd3afdcc8d7de'
  says: the proxy's admin is the ProxyAdmin 0x0e46e654
  for:
  - what
- id: admin-owner
  call: '0x0e46e654dc33f86bd9ee9b103a1bd3afdcc8d7de'
  fn: owner()(address)
  is: '0x3b84f56ccae06d51f0634e2f1550336caa47f251'
  says: the ProxyAdmin, which can upgrade the proxy, is owned by 0x3b84f56c
  for:
  - action
  - justification
  - what
- id: owner-eoa
  nonce: '0x3b84f56ccae06d51f0634e2f1550336caa47f251'
  min: 165
  says: the ProxyAdmin's owner is a key that has sent 165 transactions
  for:
  - justification
  - what
- id: tx
  tx: '0x7c4889ef0e458b619f2f4d2bc60386fe287688d77bebd28f1be7c06787786b59'
  to: '0xb40078c3871dcf6757e92f5369019fa20bf2bc15'
  ok: true
  says: a relayed call to this contract succeeded
  for:
  - evidence-2
- id: sel-sa
  selector: '0x3ea5eaaa2727a38f2a16151e8b85017f966e4656'
  fn: transferSAtoSA((address,address,address,uint216,uint32,address,uint216,bytes32,bytes32,uint8,uint256),bytes)
  says: transferSAtoSA (selector 0x9fc3fe0d, the one the transaction calls) is in the implementation
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb40078c3871dcf6757e92f5369019fa20bf2bc15'
  is: '104274796733814309'
  says: the contract holds 0.1043 ETH
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb40078c3871dcf6757e92f5369019fa20bf2bc15'
  is: '70213719'
  says: the contract holds 70.21 USDC
  for:
  - evidence-3
- id: fee-receiver
  call: '0xb40078c3871dcf6757e92f5369019fa20bf2bc15'
  fn: feeReceiver()(address)
  is: '0xf1c7d562a38fda31fadf5f2803fcba150426cc7f'
  says: the fee receiver is 0xf1c7d562
  for:
  - evidence-3
- id: fee-eth
  call: '0xb40078c3871dcf6757e92f5369019fa20bf2bc15'
  fn: beneficiaryBalance(address,address)(uint256)
  args:
  - '0xf1c7d562a38fda31fadf5f2803fcba150426cc7f'
  - '0xEeeeeEeeeEeEeeEeEeEeeEEEeeeeEeeeeeeeEEeE'
  is: '0'
  says: no ETH is credited to the fee receiver
  for:
  - evidence-3
- id: fee-usdc
  call: '0xb40078c3871dcf6757e92f5369019fa20bf2bc15'
  fn: beneficiaryBalance(address,address)(uint256)
  args:
  - '0xf1c7d562a38fda31fadf5f2803fcba150426cc7f'
  - '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  is: '0'
  says: no USDC is credited to the fee receiver
  for:
  - evidence-3
- id: relayer-eth
  call: '0xb40078c3871dcf6757e92f5369019fa20bf2bc15'
  fn: beneficiaryBalance(address,address)(uint256)
  args:
  - '0xaccfed4ba6451b54e4df35c0e60031605e6c960c'
  - '0xEeeeeEeeeEeEeeEeEeEeeEEEeeeeEeeeeeeeEEeE'
  is: '11438152912360761'
  says: a relayer wallet is credited 0.01144 ETH of the held ETH
  for:
  - evidence-3
  - whose
- id: relayer-usdc
  call: '0xb40078c3871dcf6757e92f5369019fa20bf2bc15'
  fn: beneficiaryBalance(address,address)(uint256)
  args:
  - '0xaccfed4ba6451b54e4df35c0e60031605e6c960c'
  - '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  is: '31393824'
  says: the same relayer wallet is credited 31.39 USDC of the 70.21 held
  for:
  - evidence-3
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b40078c3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: a relayer wallet holds 0.01144 ETH and 31.39 USDC of the held value as fee credit (withdrawable
    without a signature); value.whose should be mixed, not users; evidence-3: say that part of the holdings is relayer
    credit, not that all of it besides the fee receiver is users'' stealth balances (the card was edited after this
    answer)'
- who: reader-36, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SAClientERC20: a stealth balance leaves only through a relayed request whose ECDSA signature recovers
    to that stealth address; if it takes real code first, the balance stays until the owner upgrades through the
    ProxyAdmin: INFORMATIONAL under PQ-16. Correction after the refuter: whose is mixed (a relayer wallet is credited
    part of the holdings, withdrawable unsigned), and Evidence 3 says so, with the refuter''s checks.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every stealth-balance debit (transferSAtoEOA/SAtoSA/SAtoExistingSA/SAToHandler) goes through _verifySASig's raw ecrecover == saSrc (SAClientERC20.sol:228-229); no ERC-1271 path or owner rescue"
  claims: "cb3dc3ec7e4d38557723f9ef44a24518a03e08e30926bbaafd277e605062ddc5"
- who: casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the relayed request accepts any sender, so the stealth address''s owner sends it from that account, whose code vouches for its own signature first in the same transaction.'
related: []
---

## What happens

Balances credited to a stealth address leave only by a relayed request whose ECDSA signature recovers to that address. If that address takes real code first, its balance stays locked until the owner upgrades the contract; an EIP-7702 delegation keeps working.

## Evidence

- [The signature check](https://etherscan.io/address/0xb40078c3871dcf6757e92f5369019fa20bf2bc15#code) requires the recovered address to equal the stealth address that pays; there is no ERC-1271 path.
- [A relayed stealth-to-stealth transfer](https://etherscan.io/tx/0x7c4889ef0e458b619f2f4d2bc60386fe287688d77bebd28f1be7c06787786b59) went through this signed path and succeeded.
- [The contract](https://etherscan.io/address/0xb40078c3871dcf6757e92f5369019fa20bf2bc15) holds 0.1043 ETH and 70.21 USDC; a relayer wallet is credited 0.0114 ETH and 31.39 USDC of it, the fee receiver none.

## Reviewer notes

### Mechanism

The proxy runs SAClientERC20. Deposits (transferEOAtoSA, transferContractToSA and their Existing variants) credit saAccount[saDest][token] (line 167). The only functions that debit a stealth balance are transferSAtoEOA, transferSAtoSA, transferSAtoExistingSA and transferSAToHandler; each calls _verifySASig first, which builds an eth_sign hash, calls ecrecover (line 228) and requires the result to equal relayerRequest.saSrc and be non-zero (line 229), then checks the per-account nonce and expiry. Under EIP-8151 a saSrc with real code recovers nothing, so the require fails. The debit is at line 255 (and 244 for stealth-to-stealth). collectFee pays only beneficiaryBalance (fees and relayer gas credits) to msg.sender and never touches saAccount. At the block the contract is not paused, fee parameters for actions 2 and 3 are set for ETH and USDC (cap above zero), and the blacklist contract answers, so the path is open. The proxy admin is a ProxyAdmin whose owner is an EOA that has sent 165 transactions; it can upgrade the implementation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct withdrawal by the stealth address: no function debits saAccount without _verifySASig (lines 199-268).
- Ruled out: an ERC-1271 or code-size branch: _verifySASig uses raw ecrecover only (lines 224-233).
- Ruled out: an owner rescue in the implementation: the owner functions only pause, set fees, the fee receiver, exemptions, the blacklist and the transfer cap (lines 63-95); only an upgrade through the ProxyAdmin can move stealth balances.
- Ruled out: a pause or closed path: paused() is false and fee caps for actions 2 and 3 are set for ETH and USDC.
- Ruled out: a rated issue: ecrecover is called by the compiler with all gas, so no fixed gas amount; no other party holds the signature and acts on it before it is checked.
- Ruled out: the share of the holdings that are relayer gas credits rather than stealth balances is not read; relayer wallets are not listed on chain without logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

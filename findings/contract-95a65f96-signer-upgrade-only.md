---
id: contract-95a65f96-signer-upgrade-only
format: 2
title: Dino token signed claims and redemptions stop if its signer takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account moves to real code; the owner can upgrade the proxy to a new
  signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x95a65f9610b2d3b52097c9ea9c4931549e67574e'
  code: bytecode
  code_url: https://etherscan.io/address/0x95a65f9610b2d3b52097c9ea9c4931549e67574e#code
  proxy_of: '0x630e60345c9ae55effe671bfee2349ecad3cb936'
  copies: 1
  upgradeable: 'yes'
  admin: '0x24573c44467422ebf3b61292eccbdbcfe0aa57d4'
value:
  usd: 159
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Upgrade the proxy to code that can replace the signer before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: cmp-buy
  bytecode: '0x630e60345c9ae55effe671bfee2349ecad3cb936'
  has: 61010060009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16610d2a828461216d565b73ffffffffffffffffffffffffffffffffffffffff1614610d8057
  says: the signed purchase recovers the signer and requires it to equal the address in slot 0x100
  for:
  - evidence-1
  - justification
  - what
- id: cmp-claim
  bytecode: '0x630e60345c9ae55effe671bfee2349ecad3cb936'
  has: 61010060009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1661130b828461216d565b73ffffffffffffffffffffffffffffffffffffffff161461136157
  says: the signed claim makes the same comparison with slot 0x100
  for:
  - evidence-1
  - what
- id: cmp-redeem
  bytecode: '0x630e60345c9ae55effe671bfee2349ecad3cb936'
  has: 61010060009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1661180e828461216d565b73ffffffffffffffffffffffffffffffffffffffff161461186457
  says: the signed redemption makes the same comparison with slot 0x100
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x630e60345c9ae55effe671bfee2349ecad3cb936'
  has: 5b6020604051602081039080840390855afa15
  says: the recovery is a STATICCALL to the precompile with all remaining gas
  for:
  - what
- id: signer
  storage: '0x95a65f9610b2d3b52097c9ea9c4931549e67574e'
  slot: '0x100'
  is: '0x0000000000000000000000005cc216e0be9a32cc324786a5557d79fa871dcd0c'
  says: the stored signer at the block
  for:
  - justification
  - what
- id: signercode
  code: '0x5cc216e0be9a32cc324786a5557d79fa871dcd0c'
  is: empty
  says: the signer has no code at the block, so its signatures count today
  for:
  - justification
  - what
- id: initstore
  bytecode: '0x630e60345c9ae55effe671bfee2349ecad3cb936'
  has: 8161010060006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373
  says: the write of slot 0x100 inside initialize, the only one in the code
  for:
  - action
  - evidence-1
  - what
- id: initdone
  call: '0x95a65f9610b2d3b52097c9ea9c4931549e67574e'
  data: '0xccd6529600000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x44e125bf2bb6236b7a4df57968088d8616f61c46'
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize cannot run again, even from the owner, so it cannot rewrite the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: admin
  call: '0x24573c44467422ebf3b61292eccbdbcfe0aa57d4'
  fn: getProxyAdmin(address)(address)
  args:
  - '0x95a65f9610b2d3b52097c9ea9c4931549e67574e'
  is: '0x24573c44467422ebf3b61292eccbdbcfe0aa57d4'
  says: the proxy's admin is this ProxyAdmin contract
  for:
  - action
  - evidence-2
  - what
- id: adminowner
  call: '0x24573c44467422ebf3b61292eccbdbcfe0aa57d4'
  fn: owner()(address)
  is: '0x44e125bf2bb6236b7a4df57968088d8616f61c46'
  says: the ProxyAdmin's owner, who can upgrade the proxy
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x44e125bf2bb6236b7a4df57968088d8616f61c46'
  min: 32
  says: the owner has sent transactions, so it is live
  for:
  - evidence-2
- id: upgradeto
  source: '0x95a65f9610b2d3b52097c9ea9c4931549e67574e'
  file: '@openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol'
  line: 91
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the proxy's admin can replace the implementation
  for:
  - action
  - evidence-2
- id: owner
  call: '0x95a65f9610b2d3b52097c9ea9c4931549e67574e'
  fn: owner()(address)
  is: '0x44e125bf2bb6236b7a4df57968088d8616f61c46'
  says: the token's owner
  for:
  - whose
- id: withdraw-owner
  bytecode: '0x630e60345c9ae55effe671bfee2349ecad3cb936'
  has: 5b610fa9611f9a565b73ffffffffffffffffffffffffffffffffffffffff16610fc7611577565b73ffffffffffffffffffffffffffffffffffffffff161461101d57
  says: the withdraw function first requires the caller to be the owner
  for:
  - whose
- id: withdraw-send
  bytecode: '0x630e60345c9ae55effe671bfee2349ecad3cb936'
  has: 5b3373ffffffffffffffffffffffffffffffffffffffff166108fc47
  says: it then sends the whole ETH balance to the caller
  for:
  - whose
- id: paused
  call: '0x95a65f9610b2d3b52097c9ea9c4931549e67574e'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x95a65f9610b2d3b52097c9ea9c4931549e67574e'
  is: '88000000000000000'
  says: the proxy holds 0.088 ETH
  for:
  - notes
- id: sale-guard
  bytecode: '0x630e60345c9ae55effe671bfee2349ecad3cb936'
  has: 60fe544210
  says: purchases require block.timestamp < slot 0xfe (SLOAD 0xfe, TIMESTAMP, LT)
  for:
  - what
- id: sale-end
  storage: '0x95a65f9610b2d3b52097c9ea9c4931549e67574e'
  slot: '0xfe'
  is: '0x0000000000000000000000000000000000000000000000000000000063acd880'
  says: the sale ends at 1672272000, 2022-12-29
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: '1794969479'
  says: the block's timestamp is past the sale end
  for:
  - what
- id: sale-setter
  bytecode: '0x630e60345c9ae55effe671bfee2349ecad3cb936'
  has: 8060fe81905550
  says: the owner-only function 0x264a2f79 writes slot 0xfe, the only write besides initialize
  for:
  - what
- id: mintnft-sel
  selector: '0x630e60345c9ae55effe671bfee2349ecad3cb936'
  fn: mintNFT()
  says: the implementation has mintNFT()
  for:
  - what
- id: mintnft-burn
  bytecode: '0x630e60345c9ae55effe671bfee2349ecad3cb936'
  has: 610b2f60fd546111f056
  says: mintNFT burns slot 0xfd tokens with no signature check before calling the NFT contract
  for:
  - what
- id: nft-code
  code: '0x2587cfa0265be7f4f6b77e04e74b972761d86338'
  is: contract
  says: the NFT contract mintNFT calls has code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-95a65f96, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/title: signed purchases have been closed since 2022-12-29 (sale end in slot 0xfe, reopenable
    only by the owner''s sale setter 0x264a2f79); the card must state that purchases are dormant and speak of claims
    and signed redemptions as the live paths.; what-3: redemptions do not stop: mintNFT() burns tokens for an NFT
    with no signature, so only the signed redemption (and claims) fail; the card should say holders keep the unsigned
    mintNFT path. (the card was edited after this answer)'
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Dino$ token, a transparent proxy over the unverified 0x630e6034: signed claims, redemptions and
    purchases recover with ecrecover and must equal the signer in slot 0x100, written only by initialize, which
    can no longer run. Re-rated LOW -> INFORMATIONAL (PQ-17, issue signer-upgrade-only): nothing breaks unless the
    signer moves to real code; the ProxyAdmin''s owner (no code, 32 txs) can upgrade to code that replaces it. The
    refuter showed signed purchases closed at the sale end of 2022-12-29 (slot 0xfe; the owner''s setter 0x264a2f79
    can reopen them) and that mintNFT() still redeems without a signature; the reader added its checks and rewrote
    the title and What happens accordingly.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: All checks pass: three signed paths compare ecrecover with slot 0x100 (cmp-*), the only write is in initialize (reverts, initdone), the upgrade goes through a live admin (adminowner, ownernonce); no duplicate."
  claims: "fce02e3cbb8672fc757c25e41011afeb2f94ab0e103b73197e96f31b930323a1"
related: []
---

## What happens

This Dino$ token accepts signed claims and redemptions only with an ECDSA signature from one signer set at setup; signed purchases need it too, but the sale ended in 2022. Only an owner upgrade can replace the signer. If the signer takes real code, those calls fail; unsigned mintNFT still redeems.

## Evidence

- The [implementation bytecode](https://etherscan.io/address/0x630e60345c9ae55effe671bfee2349ecad3cb936#code) compares each recovered address with one stored signer, written only by its initializer.
- Only the [owner](https://etherscan.io/address/0x44e125bf2bb6236b7a4df57968088d8616f61c46), through the proxy's admin contract, can upgrade it and so replace the signer.

## Reviewer notes

### Mechanism

Unverified implementation 0x630e...b936 behind a transparent proxy. Three signed functions (selectors 0x1ddb057e, 0x5eddd157 claim, 0xc00637f4) hash two arguments with msg.sender, recover with ecrecover (STATICCALL to 0x1 with all gas, at 0x21bc) and revert 'Signature is not valid' unless the result equals the address in slot 0x100 (code at 0x0ce7, 0x12c8, 0x17cb); a nonce map at slot 0x101 stops replays. 0x1ddb057e requires msg.value equal to a product of its arguments and mints to the caller; 0x5eddd157 mints to the caller; 0xc00637f4 burns from the caller and calls the contract in slot 0xfb. Slot 0x100 is written once in the code, in initialize (0xccd65296, at 0x1a69), and initialize now reverts as already initialized. So only an upgrade replaces the signer: the EIP-1967 admin is a ProxyAdmin owned by 0x44e1...1c46, an account without code that has sent 32 transactions. The signer 0x5cc2...cd0c has no code and nonce 0. At the block the token is not paused, the sale start (slot 0xfe, 2022-12-29) has passed and 100 tokens remain in the daily allowance (slot 0xff). The ETH held is sale proceeds that only the owner can withdraw (0x31c91117).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter for the signer: the only write to slot 0x100 in the bytecode is in initialize, which reverts as already initialized; 0xf3bd1c2e writes slot 0xfb, not the signer.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the three signed functions compare the ecrecover result with slot 0x100 directly.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile forwards GAS (0x21bb).
- Ruled out: a later re-check of a signature another party holds: each signature is checked in the same call that mints or burns, with a nonce marked used.
- Ruled out: a closed path: paused() is false, slot 0xfe is in the past and slot 0xff (daily allowance) is 100 tokens, so the signed purchase is open.
- Ruled out: a full loss of service: buy(uint256) 0xd96a094a sells at the list price without a signature, and 0x14f710fe redeems a fixed amount without one; only the signed variants stop.
- Ruled out: an implementation used alone: this is the EIP-1967 proxy, initialized, the only proxy of the code in the study's copy table.
- Ruled out: Purchases live: the signed purchase requires block time before the sale end in slot 0xfe (2022-12-29); the owner-only setter 0x264a2f79 can reopen it, so it is dormant, not closed. Redemption without a signature stays open through mintNFT() (0x14f710fe), guarded only by pause.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

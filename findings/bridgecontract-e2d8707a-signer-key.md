---
id: bridgecontract-e2d8707a-signer-key
format: 2
title: "Bridge hands out a wallet's tokens on its fixed key's forgeable signature"
status: confirmed
severity: LOW
justification: "One forged key takes the hot wallet's NFTs; that wallet can withdraw its approval by one call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xe2d8707a7f994159bbcb196eb3d4212856597561"
  name: "BridgeContract"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe2d8707a7f994159bbcb196eb3d4212856597561#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Withdraw the hot wallet's approval for this bridge before moving its account to a new key."
evidence_level: source
checks:
- id: "src-const"
  source: "0xe2d8707a7f994159bbcb196eb3d4212856597561"
  file: "BridgeContract.sol"
  line: 15
  has: "address constant hotwallet = address(0x51D87492c2FEf5a0edF6E23208D9a02C61b0d08B);"
  says: "the key is a constant written into the code"
  for: [evidence-1, what, justification]
- id: "src-withdraw"
  source: "0xe2d8707a7f994159bbcb196eb3d4212856597561"
  file: "BridgeContract.sol"
  lines: [114, 121]
  has: "function withdraw("
  says: "withdraw is an external function with no modifier, so the caller is not restricted"
  for: [what, notes]
- id: "src-hash"
  source: "0xe2d8707a7f994159bbcb196eb3d4212856597561"
  file: "BridgeContract.sol"
  line: 162
  has: "bytes32 _hash = keccak256(abi.encodePacked(CONTRACT_VERSION, _timestamp, msg.sender, _requestID, _tokenID));"
  says: "the signed hash includes msg.sender, so a signature names its submitter"
  for: [what, notes]
- id: "src-recover"
  source: "0xe2d8707a7f994159bbcb196eb3d4212856597561"
  file: "BridgeContract.sol"
  line: 188
  has: "address _signer = ecrecover(_hash, _v, _r, _s);"
  says: "the signature is recovered with ecrecover, with no contract-signature branch"
  for: [what, justification, action, notes]
- id: "src-compare"
  source: "0xe2d8707a7f994159bbcb196eb3d4212856597561"
  file: "BridgeContract.sol"
  line: 191
  has: "require(hotwallet == _signer, \"bad-signature\");"
  says: "a withdrawal passes only when the recovered address equals the hotwallet"
  for: [evidence-1, what, justification, action, notes]
- id: "src-transfer"
  source: "0xe2d8707a7f994159bbcb196eb3d4212856597561"
  file: "BridgeContract.sol"
  line: 147
  has: "IERC721(tokenContract).transferFrom(hotwallet, receiver, tokenID);"
  says: "a passing withdrawal moves the token from the hotwallet to the submitter, and the bridge calls only the token"
  for: [what, notes]
- id: "bytes-const"
  bytecode: "0xe2d8707a7f994159bbcb196eb3d4212856597561"
  has: "0x7351d87492c2fef5a0edf6e23208d9a02c61b0d08b"
  says: "the deployed code contains the hotwallet address as a constant"
  for: [what]
- id: "no-set-1"
  selector: "0xe2d8707a7f994159bbcb196eb3d4212856597561"
  fn: "setSigner(address)"
  absent: true
  says: "the code has no setSigner(address)"
  for: [what, justification, notes]
- id: "no-set-2"
  selector: "0xe2d8707a7f994159bbcb196eb3d4212856597561"
  fn: "setHotwallet(address)"
  absent: true
  says: "the code has no setHotwallet(address)"
  for: [what, justification]
- id: "no-upgrade-1"
  selector: "0xe2d8707a7f994159bbcb196eb3d4212856597561"
  fn: "upgradeTo(address)"
  absent: true
  says: "the code has no upgradeTo(address)"
  for: [what, justification]
- id: "no-upgrade-2"
  selector: "0xe2d8707a7f994159bbcb196eb3d4212856597561"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the code has no upgradeToAndCall(address,bytes)"
  for: [what, justification]
- id: "hot-bal"
  call: "0xa813f6bb2a099b71ba6f397bc32563e2d45b0c76"
  fn: "balanceOf(address)(uint256)"
  args: ["0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b"]
  is: 19
  says: "the hotwallet holds 19 tokens at the block"
  for: [what, evidence-2]
- id: "approved"
  call: "0xa813f6bb2a099b71ba6f397bc32563e2d45b0c76"
  fn: "isApprovedForAll(address,address)(bool)"
  args: ["0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b", "0xe2d8707a7f994159bbcb196eb3d4212856597561"]
  is: true
  says: "the hotwallet has approved the bridge to move its tokens at the block"
  for: [what, evidence-2, notes]
- id: "withdraw-approval"
  call: "0xa813f6bb2a099b71ba6f397bc32563e2d45b0c76"
  data: "0xa22cb465000000000000000000000000e2d8707a7f994159bbcb196eb3d42128565975610000000000000000000000000000000000000000000000000000000000000000"
  from: "0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b"
  is: "0x"
  says: "the hot wallet can withdraw its approval by one call"
  for: [evidence-2, justification, action]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aada-d971-73bb-bdf4-940de3177c59, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw recovers the constant hotwallet via ecrecover (182-192) and pulls its NFT, which the approval allows (19 held, approved); the hot wallet can withdraw that approval; nothing replaces the key"
  claims: "cc02fdc24cd2e77971bf0aa8ae4b42352ccb75d9315f1dd1f02403eb358ff009"
related:
- bridgecontract-e2d8707a-fixed-signer
---

## What happens

A caller who shows an ECDSA signature of one fixed hot wallet key receives an NFT that the hot wallet holds and approved this bridge to move. A quantum attacker who derives that key can take all 19, even after the hot wallet's account moves to a post-quantum key.

## Evidence

- [The contract's code page](https://etherscan.io/address/0xe2d8707a7f994159bbcb196eb3d4212856597561#code): the key is a constant at line 15 and is checked against the recovered signer at line 191.
- The [hot wallet](https://etherscan.io/address/0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b) holds 19 of the tokens and has approved the bridge to move them.

## Reviewer notes

### Mechanism

withdraw (114-126) has no modifier; _checkWithdrawSignature hashes the version, time, msg.sender, withdrawal id and token id, _checkSig (182-192) recovers with ecrecover and requires the constant hotwallet. _withdrawFromHotwallet calls the token's transferFrom(hotwallet, msg.sender, tokenID), which the approval allows. Nothing replaces the key. Rated LOW (exposure rubric): one known operator changes a setting, the approval.

### Checks

- eth_getCode at block 26,700,000: 5,261 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xe2d8707a7f994159bbcb196eb3d4212856597561: verified, name BridgeContract
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a mint through the bridge: the token refuses it.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: read again for #5237 (skylenet): 19 NFTs stay exposed while the hot wallet's approval stands, and it can withdraw that approval by one call; LOW stands. Dropped a last-withdrawal block: the event there is a mint.

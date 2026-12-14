---
id: synthesisbtc-416ebf83-mpc-signer
format: 2
title: Symbiosis BTC synthesis mints bridged BTC on one forgeable MPC key
status: confirmed
severity: MEDIUM
justification: Its only minter runs requests signed by one ECDSA MPC key, with no mint cap; the fix is a new bridge or an upgrade.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-13
block: 26620000
contract:
  address: "0x416ebf83677c0bb2638028d11d9077cab2f13afc"
  name: "SynthesisBTC"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x416ebf83677c0bb2638028d11d9077cab2f13afc#code
  proxy_of: "0x94335309b0450980b8a3c9abcc55a1f3ee1beef8"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x1da522b35363c1eda4833bc121c8f3c67b2caa75"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move minting to a bridge that checks a post-quantum signature, and set a mint cap on each synthetic BTC token meanwhile.
evidence_level: source
checks:
- id: bridge
  call: "0x416ebf83677c0bb2638028d11d9077cab2f13afc"
  fn: bridge()(address)
  is: "0x5523985926aa12ba58dc5ad00ddca99678d7227e"
  says: its bridge is Symbiosis BridgeV2 0x55239859
  for: [what, evidence-1, justification]
- id: only-bridge
  source: "0x94335309b0450980b8a3c9abcc55a1f3ee1beef8"
  file: contracts/synth-core/SynthesisBTC.sol
  line: 104
  has: 'require(bridge == msg.sender, "Symb: caller is not the bridge");'
  says: the mint runs only for the bridge
  for: [what, evidence-1]
- id: mint-fn
  source: "0x94335309b0450980b8a3c9abcc55a1f3ee1beef8"
  file: contracts/synth-core/SynthesisBTC.sol
  line: 157
  has: ) external onlyBridge whenRunning {
  says: metaMintSyntheticTokenBTC is bridge-only and needs the contract running
  for: [what, evidence-1]
- id: mint-call
  source: "0x94335309b0450980b8a3c9abcc55a1f3ee1beef8"
  file: contracts/synth-core/SynthesisBTC.sol
  line: 176
  has: ISyntFabric(fabric).synthesize(
  says: it has its fabric mint the synthetic token for the request's amount
  for: [what, evidence-1]
- id: fabric
  call: "0x416ebf83677c0bb2638028d11d9077cab2f13afc"
  fn: fabric()(address)
  is: "0x2fcab974e5096ff9689dffdc707f9069b3343b41"
  says: its fabric is 0x2fcab974
  for: [what, notes]
- id: fabric-impl
  storage: "0x2fcab974e5096ff9689dffdc707f9069b3343b41"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000007adfaf000e9c0b4dfb09884ec1491c37dcda5b83"
  says: the fabric runs SyntFabric 0x7adfaf00
  for: [notes]
- id: fabric-mint
  source: "0x7adfaf000e9c0b4dfb09884ec1491c37dcda5b83"
  file: contracts/synth-core/SyntFabric.sol
  line: 119
  has: SyntERC20(_stoken).mint(_to, _amount);
  says: the fabric mints the synthetic token
  for: [what, notes]
- id: symbtc-owner
  call: "0x81c3060ba8e87c06a493a5549e202ee3741a794c"
  fn: owner()(address)
  is: "0x2fcab974e5096ff9689dffdc707f9069b3343b41"
  says: symBTC 0x81c3060b is owned, and so minted, by that fabric
  for: [what, evidence-2]
- id: symbtc-supply
  call: "0x81c3060ba8e87c06a493a5549e202ee3741a794c"
  fn: totalSupply()(uint256)
  is: 739250713
  says: symBTC's supply is about 7.39 (8 decimals)
  for: [evidence-2]
- id: cap-off
  call: "0x416ebf83677c0bb2638028d11d9077cab2f13afc"
  fn: mintCap(address)(uint256)
  args: ["0x81c3060ba8e87c06a493a5549e202ee3741a794c"]
  is: 0
  says: symBTC has no mint cap set
  for: [what, evidence-2, action]
- id: cap-zero
  source: "0x94335309b0450980b8a3c9abcc55a1f3ee1beef8"
  file: contracts/synth-core/SynthesisBTC.sol
  line: 322
  has: cap == 0 || IERC20(_stoken).totalSupply() <= cap,
  says: a zero cap means no limit
  for: [what, evidence-2]
- id: transmitter
  call: "0x5523985926aa12ba58dc5ad00ddca99678d7227e"
  fn: isTransmitter(address)(bool)
  args: ["0x416ebf83677c0bb2638028d11d9077cab2f13afc"]
  is: true
  says: BridgeV2 trusts it as a receive side it may call
  for: [what, evidence-1]
- id: bv2-impl
  storage: "0x5523985926aa12ba58dc5ad00ddca99678d7227e"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000001995bb51aabe557ce119249289c37e0bf5282f32"
  says: BridgeV2 runs 0x1995bb51, whose source backs the checks below
  for: [evidence-1]
- id: bv2-sig
  source: "0x1995bb51aabe557ce119249289c37e0bf5282f32"
  file: contracts/synth-core/bridge/BridgeV2.sol
  line: 73
  has: 'require(SignatureChecker.isValidSignatureNow(mpc(), hash, signature), "BridgeV2: invalid signature");'
  says: BridgeV2 accepts a request signed by the MPC key
  for: [what, evidence-1, justification]
- id: bv2-call
  source: "0x1995bb51aabe557ce119249289c37e0bf5282f32"
  file: contracts/synth-core/bridge/BridgeV2.sol
  line: 252
  has: (bool success, bytes memory data) = _receiveSide.call(_callData);
  says: and calls the trusted receive side with the request's calldata
  for: [what, evidence-1]
- id: mpc
  call: "0x5523985926aa12ba58dc5ad00ddca99678d7227e"
  fn: mpc()(address)
  is: "0xbb95c6ed306c9a7ccb78068da493e7f9fcda79f9"
  says: the MPC signer at the block is 0xbb95c6ed
  for: [what, evidence-1]
- id: mpc-eoa
  code: "0xbb95c6ed306c9a7ccb78068da493e7f9fcda79f9"
  is: empty
  says: the MPC signer has no code, so its signature is checked with ECDSA
  for: [what, evidence-1, justification]
- id: paused
  call: "0x416ebf83677c0bb2638028d11d9077cab2f13afc"
  fn: paused()(bool)
  is: false
  says: it is not paused
  for: [notes]
- id: safemode
  call: "0x416ebf83677c0bb2638028d11d9077cab2f13afc"
  fn: safeMode()(bool)
  is: false
  says: it is not in safe mode
  for: [notes]
- id: owner
  call: "0x416ebf83677c0bb2638028d11d9077cab2f13afc"
  fn: owner()(address)
  is: "0x5112eba9bc2468bb5134cbfbeab9334edae7106a"
  says: its owner is the Safe 0x5112eba9
  for: [justification, action, evidence-3]
- id: owner-threshold
  call: "0x5112eba9bc2468bb5134cbfbeab9334edae7106a"
  fn: getThreshold()(uint256)
  is: 3
  says: the owner Safe needs 3 signatures
  for: [notes]
- id: admin-owner
  call: "0x1da522b35363c1eda4833bc121c8f3c67b2caa75"
  fn: owner()(address)
  is: "0x5112eba9bc2468bb5134cbfbeab9334edae7106a"
  says: its proxy admin is owned by the same Safe
  for: [justification, action, evidence-3]
- id: set-bridge
  source: "0x94335309b0450980b8a3c9abcc55a1f3ee1beef8"
  file: contracts/synth-core/SynthesisBTC.sol
  lines: [426, 428]
  has: bridge = _bridge;
  says: the owner can move it to another bridge, only while paused
  for: [justification, action, evidence-3]
- id: set-cap
  source: "0x94335309b0450980b8a3c9abcc55a1f3ee1beef8"
  file: contracts/synth-core/SynthesisBTC.sol
  line: 335
  has: function setMintCap(address _stoken, uint256 _cap) external onlyOwner {
  says: the owner can set a mint cap
  for: [action]
- id: mpc-nonce
  nonce: "0xbb95c6ed306c9a7ccb78068da493e7f9fcda79f9"
  is: 0
  says: the MPC key has never sent a transaction itself; requests arrive signed
  for: [notes]
- id: safe-owners
  call: "0x5112eba9bc2468bb5134cbfbeab9334edae7106a"
  fn: getOwners()(address[])
  is: ["0x1ff01aecfe949a948fc28058fc36945c44e6a9c8", "0xdd335d90de6e4ece62c966ff07a000cf26e19c0e", "0x74bcc68b52e3de4c105cee3eb1814fe496a60ab9", "0x32e42eee9586d685a40a26f8bac4197cea967b5f", "0x03b297540faa0378de101ded2df308a6bb291d1c"]
  says: the owner Safe has five owners
  for: [evidence-3, notes]
- id: bv2-owner
  call: "0x5523985926aa12ba58dc5ad00ddca99678d7227e"
  fn: owner()(address)
  is: "0x5112eba9bc2468bb5134cbfbeab9334edae7106a"
  says: BridgeV2 is owned by the same Safe
  for: [notes]
- id: bv2-change-mpc
  source: "0x1995bb51aabe557ce119249289c37e0bf5282f32"
  file: contracts/synth-core/bridge/BridgeV2.sol
  line: 210
  has: function changeMPC(address _newMPC) external onlyOwnerOrMPC returns (bool) {
  says: BridgeV2's owner or its MPC can replace the MPC
  for: [notes]
sources:
- who: "skylenet:T-01a273f1-8268-723a-a52f-e9b394989481"
  date: 2026-12-14
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude (Anthropic)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: metaMintSyntheticTokenBTC is bridge-only (line 104) behind BridgeV2's MPC signature (73); symBTC cap 0; the owner Safe can move the bridge only while paused (425-428)"
  claims: "5c2e8429b3aa5a1a1c6268815313d768e8d302e9aae4338a6fcf239fd41e54d9"
related:
- bridgev2-55239859-mpc-signer
- portal-b8f275fb-mpc-signer
---

## What happens

This contract mints Symbiosis's synthetic BTC on Ethereum for deposits seen on Bitcoin, only when Symbiosis BridgeV2 calls. BridgeV2 runs any request signed by one MPC key checked with ECDSA. Forging that key mints any amount of symBTC to any address: no mint cap is set.

## Evidence

- Only [BridgeV2](https://etherscan.io/address/0x1995bb51aabe557ce119249289c37e0bf5282f32#code) may call [the mint](https://etherscan.io/address/0x94335309b0450980b8a3c9abcc55a1f3ee1beef8#code), and it runs requests signed by its MPC key, an account without code.
- [symBTC](https://etherscan.io/address/0x81c3060ba8e87c06a493a5549e202ee3741a794c) is minted through this contract's fabric; its mint cap is 0, which means none, and about 7.39 exist.
- [The owner](https://etherscan.io/address/0x5112eba9bc2468bb5134cbfbeab9334edae7106a), a 3-of-5 Safe that also owns the proxy admin, can upgrade it or move it to another bridge while paused.

## Reviewer notes

### Mechanism

metaMintSyntheticTokenBTC (SynthesisBTC 155-238) is onlyBridge and whenRunning. It marks the external id, checks the request's serial is the next one for the real token (a forged request can carry it), has the fabric mint the amount to itself and the fee to the bridge, then sends the amount to the request's recipient or through the MetaRouter. _requireMintCap passes when the cap is 0. BridgeV2 accepts a request signed by mpc() (SignatureChecker; the MPC has no code, so ECDSA) and calls a transmitter receive side with its calldata; this contract is one. The MPC key at this block (0xbb95c6ed) differs from the one the Portal card read at 26,590,000: the owner rotated it, which changes nothing in the scheme. BridgeV2's owner is the same Safe, which with the MPC itself can replace the MPC (changeMPC). Guards read: not paused, safe mode off; the Safe controls pause, the cap, the bridge and the upgrade. A post-quantum fix needs a bridge that checks a post-quantum signature, which does not exist yet: a new deployment then a setting, or an upgrade: MEDIUM, like the Portal and BridgeV2 cards.

### Checks

- Header facts at block 26,620,000; the contract holds no ETH or priced token, so value is 0 and whose stays empty.
- symBTC is not priced by the registry's token list; its supply is given as a read, not a value.
- Other synthetic tokens of this fabric were not listed (no log scan).

### History

- 2026-12-14: scaffolded by tools/new_finding.py at block 26620000.
- 2026-12-14: judgment written for issue #2586; proposed MEDIUM.
- 2026-12-14: confirmed for #2598: the Safe's owners, BridgeV2's owner and its MPC change read; MEDIUM kept, like the BridgeV2 and Portal cards.

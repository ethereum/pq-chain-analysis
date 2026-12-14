---
id: synthesis-d7c3df25-mpc-signer
format: 2
title: Symbiosis synthesis mints bridged tokens on one forgeable MPC key
status: confirmed
severity: MEDIUM
justification: Its only minter runs requests signed by one ECDSA MPC key, with no mint cap; only a proxy upgrade changes its bridge.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-13
block: 26620000
contract:
  address: "0xd7c3df25683871d18bc838e4f619126442dd38b3"
  name: "Synthesis"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd7c3df25683871d18bc838e4f619126442dd38b3#code
  proxy_of: "0x174c6d73b2fc1a0b434839c49eba6f281587540b"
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
action: Upgrade to mint only on a post-quantum signed request, and set mint caps on the synthetic tokens meanwhile.
evidence_level: source
checks:
- id: bridge
  call: "0xd7c3df25683871d18bc838e4f619126442dd38b3"
  fn: bridge()(address)
  is: "0x5523985926aa12ba58dc5ad00ddca99678d7227e"
  says: its bridge is Symbiosis BridgeV2 0x55239859
  for: [what, evidence-1, justification]
- id: only-bridge
  source: "0x174c6d73b2fc1a0b434839c49eba6f281587540b"
  file: contracts/synth-core/Synthesis.sol
  line: 154
  has: 'require(bridge == msg.sender, "Symb: caller is not the bridge");'
  says: the mints run only for the bridge
  for: [what, evidence-1]
- id: mint-fn
  source: "0x174c6d73b2fc1a0b434839c49eba6f281587540b"
  file: contracts/synth-core/Synthesis.sol
  line: 215
  has: ) external onlyBridge whenRunning {
  says: mintSyntheticToken is bridge-only and needs the contract running
  for: [what, evidence-1]
- id: mint-call
  source: "0x174c6d73b2fc1a0b434839c49eba6f281587540b"
  file: contracts/synth-core/Synthesis.sol
  line: 226
  has: ISyntFabric(fabric).synthesize(
  says: it has its fabric mint the synthetic token to the named recipient
  for: [what, evidence-1]
- id: bridge-set
  source: "0x174c6d73b2fc1a0b434839c49eba6f281587540b"
  file: contracts/synth-core/Synthesis.sol
  line: 181
  has: bridge = _bridge;
  says: the bridge is set in the initializer, the only place this code writes it
  for: [justification, action, evidence-3]
- id: fabric
  call: "0xd7c3df25683871d18bc838e4f619126442dd38b3"
  fn: fabric()(address)
  is: "0xbbfb7cb70f84fb6fe1cb13e42a0b71efde769428"
  says: its fabric is 0xbbfb7cb7
  for: [what, notes]
- id: fabric-impl
  storage: "0xbbfb7cb70f84fb6fe1cb13e42a0b71efde769428"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000071e761c2b3cd3d56ab33a145b3524ca5bdbc5238"
  says: the fabric runs SyntFabric 0x71e761c2
  for: [notes]
- id: fabric-mint
  source: "0x71e761c2b3cd3d56ab33a145b3524ca5bdbc5238"
  file: contracts/synth-core/SyntFabric.sol
  line: 118
  has: SyntERC20(_stoken).mint(_to, _amount);
  says: the fabric mints the synthetic token
  for: [what, notes]
- id: quai-owner
  call: "0x70b7f7044d2ca8e2f1e999b90ef16d7cb7a0cda1"
  fn: owner()(address)
  is: "0xbbfb7cb70f84fb6fe1cb13e42a0b71efde769428"
  says: the synthetic QUAI token 0x70b7f704 is owned, and so minted, by that fabric
  for: [what, evidence-2]
- id: quai-cap
  call: "0xd7c3df25683871d18bc838e4f619126442dd38b3"
  fn: mintCap(address)(uint256)
  args: ["0x70b7f7044d2ca8e2f1e999b90ef16d7cb7a0cda1"]
  is: 0
  says: that token has no mint cap set
  for: [what, evidence-2, action]
- id: cap-zero
  source: "0x174c6d73b2fc1a0b434839c49eba6f281587540b"
  file: contracts/synth-core/Synthesis.sol
  line: 799
  has: cap == 0 || IERC20(_stoken).totalSupply() <= cap,
  says: a zero cap means no limit
  for: [what, evidence-2]
- id: transmitter
  call: "0x5523985926aa12ba58dc5ad00ddca99678d7227e"
  fn: isTransmitter(address)(bool)
  args: ["0xd7c3df25683871d18bc838e4f619126442dd38b3"]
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
  call: "0xd7c3df25683871d18bc838e4f619126442dd38b3"
  fn: paused()(bool)
  is: false
  says: it is not paused
  for: [notes]
- id: safemode
  call: "0xd7c3df25683871d18bc838e4f619126442dd38b3"
  fn: safeMode()(bool)
  is: false
  says: it is not in safe mode
  for: [notes]
- id: owner
  call: "0xd7c3df25683871d18bc838e4f619126442dd38b3"
  fn: owner()(address)
  is: "0x5112eba9bc2468bb5134cbfbeab9334edae7106a"
  says: its owner is the Safe 0x5112eba9
  for: [action, notes]
- id: owner-threshold
  call: "0x5112eba9bc2468bb5134cbfbeab9334edae7106a"
  fn: getThreshold()(uint256)
  is: 3
  says: the owner Safe needs 3 signatures
  for: [evidence-3, notes]
- id: admin-owner
  call: "0x1da522b35363c1eda4833bc121c8f3c67b2caa75"
  fn: owner()(address)
  is: "0x5112eba9bc2468bb5134cbfbeab9334edae7106a"
  says: its proxy admin is owned by the same Safe
  for: [justification, action, evidence-3]
- id: set-cap
  source: "0x174c6d73b2fc1a0b434839c49eba6f281587540b"
  file: contracts/synth-core/Synthesis.sol
  line: 812
  has: function setMintCap(address _stoken, uint256 _cap) external onlyOwner {
  says: the owner can set a mint cap
  for: [action]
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
- id: quai-symbol
  call: "0x70b7f7044d2ca8e2f1e999b90ef16d7cb7a0cda1"
  fn: symbol()(string)
  is: QUAI
  says: token 0x70b7f704 is QUAI
  for: [evidence-2]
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
  note: "tools/verify_card.py, another model, from --prepare: Synthesis mints only for BridgeV2 (line 154), which runs requests signed by an MPC key without code (BridgeV2 73); QUAI has mint cap 0, which means none; only an upgrade moves its bridge"
  claims: "839b0ee64aea5c69d5b8f12394e26cede1f8ccb85ee1134e86b26c99ac634075"
related:
- bridgev2-55239859-mpc-signer
- portal-b8f275fb-mpc-signer
- synterc20-70b7f704-signed-shortcut-lost
---

## What happens

This contract mints Symbiosis's synthetic tokens on Ethereum for tokens locked on other chains, only when Symbiosis BridgeV2 calls. BridgeV2 runs any request signed by one MPC key checked with ECDSA. Forging that key mints any amount of these tokens to any address: no mint cap is set.

## Evidence

- Only [BridgeV2](https://etherscan.io/address/0x1995bb51aabe557ce119249289c37e0bf5282f32#code) may call [the mints](https://etherscan.io/address/0x174c6d73b2fc1a0b434839c49eba6f281587540b#code), and it runs requests signed by its MPC key, an account without code.
- The synthetic [QUAI token](https://etherscan.io/address/0x70b7f7044d2ca8e2f1e999b90ef16d7cb7a0cda1) is minted through this contract's fabric; its mint cap is 0, which means none.
- The bridge is set only at initialization; the proxy admin, owned by a [3-of-5 Safe](https://etherscan.io/address/0x5112eba9bc2468bb5134cbfbeab9334edae7106a), can upgrade it.

## Reviewer notes

### Mechanism

mintSyntheticToken, metaMintSyntheticToken, metaMintSyntheticTokenBTC and revertBurn (Synthesis 207-399, 761) are onlyBridge and whenRunning; each has the fabric mint the request's amount to the request's recipient (or through the MetaRouter), then checks the mint cap, which passes when the cap is 0. BridgeV2 accepts a request signed by mpc() (SignatureChecker; the MPC has no code, so ECDSA) and calls a transmitter receive side with its calldata; this contract is one. Unlike SynthesisBTC, this code has no setBridge: what it trusts changes only by a proxy upgrade, or through BridgeV2's own MPC key change, which its owner (the same Safe) or the MPC itself makes (changeMPC). Guards read: not paused, safe mode off; the Safe controls pause, the caps and the upgrade. The fix is an upgrade once a post-quantum signer exists: MEDIUM, like the Portal and BridgeV2 cards.

### Checks

- Header facts at block 26,620,000; the contract holds no ETH or priced token, so value is 0 and whose stays empty.
- The synthetic tokens are not priced by the registry's token list; the fabric's full list of tokens was not enumerated (no log scan).

### History

- 2026-12-14: scaffolded by tools/new_finding.py at block 26620000.
- 2026-12-14: judgment written for issue #2586; proposed MEDIUM.
- 2026-12-14: confirmed for #2598: the Safe's owners, BridgeV2's owner and its MPC change read; MEDIUM kept, like the BridgeV2 and Portal cards.

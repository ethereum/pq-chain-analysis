---
id: tokenbridge-ee0cce98-signer-quorum
format: 2
title: "Token bridge releases tokens on forgeable Wormhole guardian signatures"
status: confirmed
severity: MEDIUM
justification: "Forged guardian keys release the ASG users lock here; its proxy admin can upgrade it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xee0cce9859a90fa6e2b7518205bef4c799b716d7"
  name: "TokenBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xee0cce9859a90fa6e2b7518205bef4c799b716d7#code
  proxy_of: "0xbcd2619ab95f49b1a660c383756a4c83359ce05d"
  copies: 2
  family: '0xb5fb9e66bf315f6787dece45fe2edba90b3d6c9f05d7ff518cf09100725837b0'
  upgradeable: "yes"
  admin: "0x2a6c19f62d7f8fa814ace7b9b1ba27b27f64c65b"
value:
  usd: 51
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check a post-quantum attestation before it pays."
evidence_level: source
checks:
- id: "impl"
  storage: "0xee0cce9859a90fa6e2b7518205bef4c799b716d7"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000bcd2619ab95f49b1a660c383756a4c83359ce05d"
  says: "the proxy runs this implementation"
  for:
  - proxy_of
  - upgradeable
- id: "core"
  call: "0xee0cce9859a90fa6e2b7518205bef4c799b716d7"
  fn: "wormhole_core_bridge_address()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the contract reads Wormhole core as its verifier"
  for:
  - what
  - evidence-1
- id: "verify"
  source: "0xbcd2619ab95f49b1a660c383756a4c83359ce05d"
  file: "contracts/TokenBridge.sol"
  line: 165
  has: "(IWormhole.VM memory vm, bool valid, string memory reason) = core_bridge.parseAndVerifyVM(encodedToken);"
  says: "the implementation accepts a message only after Wormhole verifies its guardian signatures"
  for:
  - what
  - evidence-1
  - justification
- id: "admin"
  storage: "0xee0cce9859a90fa6e2b7518205bef4c799b716d7"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000002a6c19f62d7f8fa814ace7b9b1ba27b27f64c65b"
  says: "the proxy admin can upgrade the implementation"
  for:
  - evidence-3
  - justification
  - action
- id: "admin-owner"
  call: "0x2a6c19f62d7f8fa814ace7b9b1ba27b27f64c65b"
  fn: "owner()(address)"
  is: "0x84ecf06572ffcf2d445832eda18d7d43a9c88e77"
  says: "the proxy admin is controlled by a live owner"
  for:
  - evidence-3
  - justification
- id: "no-setter"
  selector: "0xbcd2619ab95f49b1a660c383756a4c83359ce05d"
  fn: "setWormhole(address)"
  absent: true
  says: "the implementation has no external Wormhole setter"
  for:
  - notes
- id: "ecdsa"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "/contracts/Messages.sol"
  line: 93
  has: "if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){"
  says: "the core recovers each guardian signature with ecrecover"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: "quorum"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "quorum(uint256)(uint256)"
  args: ["19"]
  is: "13"
  says: "19 guardians need 13 signatures"
  for:
  - what
  - evidence-2
- id: "idx"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "getCurrentGuardianSetIndex()(uint32)"
  is: "8"
  says: "the current guardian set is set 8"
  for:
  - notes
- id: "pays-users"
  source: "0xbcd2619ab95f49b1a660c383756a4c83359ce05d"
  file: "contracts/TokenBridge.sol"
  line: 188
  has: "SafeToken.safeTransfer(out.dstToken, out.dstUser, amt);"
  says: "a verified message pays the bridged token to the user it names"
  for:
  - what
  - evidence-1
- id: "owner-withdraw"
  source: "0xbcd2619ab95f49b1a660c383756a4c83359ce05d"
  file: "contracts/TokenBridge.sol"
  lines: [207, 208]
  has: "function withdrawEmergency(address token_, address to, uint256 value) external onlyOwner { SafeToken.safeTransfer(token_, to, value);"
  says: "the owner moves any token out by a direct call"
  for:
  - notes
- id: "only-token"
  source: "0xbcd2619ab95f49b1a660c383756a4c83359ce05d"
  file: "contracts/TokenBridge.sol"
  line: 182
  has: "require(out.dstToken == address(token));"
  says: "a release pays only the bridge's own token"
  for:
  - what
  - justification
  - notes
- id: "token-is"
  call: "0xee0cce9859a90fa6e2b7518205bef4c799b716d7"
  fn: "token()(address)"
  is: "0xb533687ef77459093368c43e95f8df1c2b5a1f7a"
  says: "the bridge's token"
  for:
  - what
- id: "token-sym"
  call: "0xb533687ef77459093368c43e95f8df1c2b5a1f7a"
  fn: "symbol()(string)"
  is: "ASG"
  says: "that token is ASG"
  for:
  - what
  - justification
- id: "asg-held"
  call: "0xb533687ef77459093368c43e95f8df1c2b5a1f7a"
  fn: "balanceOf(address)(uint256)"
  args: ["0xee0cce9859a90fa6e2b7518205bef4c799b716d7"]
  is: 0
  says: "the bridge holds no ASG at the block"
  for:
  - what
  - notes
- id: "lock-in"
  source: "0xbcd2619ab95f49b1a660c383756a4c83359ce05d"
  file: "contracts/TokenBridge.sol"
  line: 89
  has: "SafeToken.safeTransferFrom(address(token), account, address(this), exactAmt);"
  says: "sendToken locks the sender's ASG in the bridge"
  for:
  - what
  - justification
- id: "eth-held"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xee0cce9859a90fa6e2b7518205bef4c799b716d7"]
  is: 32581155725846171
  says: "the bridge holds 0.0326 ETH"
  for:
  - notes
- id: dividend-owner
  call: '0x8b1916e28beee90cf7911a50b006caed2ebf8d9a'
  fn: owner()(address)
  is: '0xb533687ef77459093368c43e95f8df1c2b5a1f7a'
  says: the dividend contract belongs to the ASG token
  for:
  - notes
  - whose
- id: dividends
  logs: '0x8b1916e28beee90cf7911a50b006caed2ebf8d9a'
  topic: '0xee503bee2bb6a87e57bc57db795f98137327401a0e7b7ce42e37926cc1a9ca4d'
  topics:
  - '0x000000000000000000000000ee0cce9859a90fa6e2b7518205bef4c799b716d7'
  from: 19659439
  to: 20186725
  count: 5
  says: ASG's dividend contract paid the bridge ETH in five DividendWithdrawn events, for the ASG it held
  for:
  - notes
  - whose
- id: eth-in
  source: '0xbcd2619ab95f49b1a660c383756a4c83359ce05d'
  file: contracts/TokenBridge.sol
  line: 65
  has: receive() external payable {}
  says: ETH enters the bridge through receive()
  for:
  - notes
  - whose
- id: upgrade
  call: '0x2a6c19f62d7f8fa814ace7b9b1ba27b27f64c65b'
  data: '0x99a88ec4000000000000000000000000ee0cce9859a90fa6e2b7518205bef4c799b716d7000000000000000000000000bcd2619ab95f49b1a660c383756a4c83359ce05d'
  from: '0x84ecf06572ffcf2d445832eda18d7d43a9c88e77'
  is: 0x
  says: the proxy admin's owner can upgrade the proxy at the block
  for:
  - justification
  - action
  - notes
- id: upgrade-other
  call: '0x2a6c19f62d7f8fa814ace7b9b1ba27b27f64c65b'
  data: '0x99a88ec4000000000000000000000000ee0cce9859a90fa6e2b7518205bef4c799b716d7000000000000000000000000bcd2619ab95f49b1a660c383756a4c83359ce05d'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: 'Ownable: caller is not the owner'
  says: another account cannot upgrade the proxy
  for:
  - justification
  - action
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aee0-fc99-72dd-98e2-380e96267349, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks hold: the release needs 13 of 19 guardian ECDSA signatures, the proxy admin's owner can upgrade, and the 0.0326 ETH is five dividend payments with no ETH-out path."
  claims: "f2271b84e604ac1dba46261d069a2ef5c32e31cde8a7dd80ac7bd00c4403b10d"
related:
- tokenbridge-ee0cce98-rotate-signer-before-migrating
---

## What happens

This bridge locks the ASG users send to another chain and pays ASG to the user a Wormhole message names. Wormhole believes ECDSA signatures of 13 of its 19 guardians. A quantum attacker who derives 13 keys can send itself the ASG locked here, none at the block.

## Evidence

- [The bridge](https://etherscan.io/address/0xbcd2619ab95f49b1a660c383756a4c83359ce05d#code) pays only after the Wormhole core verifies the message.
- [The core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ecrecover; 13 of 19 are enough.
- The [proxy admin's owner](https://etherscan.io/address/0x84ecf06572ffcf2d445832eda18d7d43a9c88e77) can upgrade the bridge.

## Reviewer notes

### Mechanism

The release path (receiveEncodedToken) calls parseAndVerifyVM on the core bridge, requires out.dstToken to be its token, ASG, and transfers it to out.dstUser; it checks no pause. The owner can also move any token out by a direct call. The 0.0326 ETH held at the block is dividend income from ASG's RevShare contract 0x8b1916e2 in five payments; no function pays it to users, and the current implementation has no ETH-out path, so only the proxy admin's upgrade can move it. Rated MEDIUM (exposure rubric, step 3): a contract upgrade. whose: operator.

### Checks

- eth_getCode at block 26,700,000: 2,227 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xbcd2619ab95f49b1a660c383756a4c83359ce05d
- EIP-1967 admin slot at block 26,700,000: 0x2a6c19f62d7f8fa814ace7b9b1ba27b27f64c65b
- Sourcify for 0xee0cce9859a90fa6e2b7518205bef4c799b716d7: verified, name TransparentUpgradeableProxy
- Sourcify for 0xbcd2619ab95f49b1a660c383756a4c83359ce05d: verified, name TokenBridge
- value at block 26,700,000: 0.03 ETH + 0 priced tokens = $51
- Ruled out: a setter for the Wormhole address: none.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- What it holds at the block is 0.03258116 ETH (the $51): five DividendWithdrawn payments from ASG's RevShare contract 0x8b1916e2 (dividends, dividend-owner), entering through receive() (eth-in). No function sends ETH out; withdrawEmergency moves ERC20 tokens only (owner-withdraw), so the ETH stays unless the proxy admin upgrades. The ASG at stake is whatever users lock next.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading: the card now says a release pays only ASG, of which the bridge holds none at the block; MEDIUM proposal kept (step 3: the proxy admin's upgrade; value never sets the rating); whose of the ETH is open.
- 2026-12-25: question answered: the 0.0326 ETH is five dividend payments from ASG's RevShare contract for the ASG locked in the bridge; no function pays it to users and the current implementation has no ETH-out path, so whose is operator; MEDIUM kept (step 3: the proxy admin's upgrade).

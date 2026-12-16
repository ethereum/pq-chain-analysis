---
id: escrow-0fa75c2c-proof-signatures
format: 2
title: Eureka escrow releases tokens on votes a quantum computer could forge
status: confirmed
severity: HIGH
justification: Forged Ed25519 votes pass the cosmoshub-0 proof; its tokens pay out, and only the Hub's validators can fix it.
category: quantum-exposure
pattern: PQ-27
study:
as_of: 2026-12-15
block: 26638000
contract:
  address: "0x0fa75c2c49d7db7ed62c5fb70bf78ba614ae6a89"
  name: "Escrow"
  project: cosmos
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0fa75c2c49d7db7ed62c5fb70bf78ba614ae6a89#code
  proxy_of: "0x5474048d4305f5e588df148380535e4e4df590ad"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xa348cfe719b63151f228e3c30eb424ba5a983012"
value:
  usd: 411786
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Plan how cosmoshub-0 stops trusting Ed25519 votes, and tell escrow users what to do before quantum computers arrive.
evidence_level: source
checks:
- id: send-only-ics20
  source: "0x5474048d4305f5e588df148380535e4e4df590ad"
  file: Escrow.sol
  line: 52
  has: "function send(IERC20 token, address to, uint256 amount) external onlyICS20 {"
  says: only the transfer app can send tokens out of the escrow
  for: [what, evidence-1]
- id: only-ics20
  source: "0x5474048d4305f5e588df148380535e4e4df590ad"
  file: Escrow.sol
  line: 78
  has: "require(_msgSender() == _getEscrowStorage()._ics20, EscrowUnauthorized(_msgSender()));"
  says: the escrow checks its caller is the transfer app
  for: [what, notes]
- id: ics20
  call: "0x0fa75c2c49d7db7ed62c5fb70bf78ba614ae6a89"
  fn: ics20()(address)
  is: "0xa348cfe719b63151f228e3c30eb424ba5a983012"
  says: the escrow's only sender is the transfer app
  for: [what, notes]
- id: beacon-owner
  call: "0xc0982dbe4cbf7c89c0310d43e7581f12e37bb573"
  fn: owner()(address)
  is: "0xa348cfe719b63151f228e3c30eb424ba5a983012"
  says: the transfer app owns the escrow beacon and can upgrade the escrow
  for: [admin, notes, justification, action]
- id: beacon-impl
  call: "0xc0982dbe4cbf7c89c0310d43e7581f12e37bb573"
  fn: implementation()(address)
  is: "0x5474048d4305f5e588df148380535e4e4df590ad"
  says: the escrow beacon points at this Escrow implementation
  for: [notes]
- id: transfer-escrow
  call: "0xa348cfe719b63151f228e3c30eb424ba5a983012"
  fn: getEscrow(string)(address)
  args: ["cosmoshub-0"]
  is: "0x0fa75c2c49d7db7ed62c5fb70bf78ba614ae6a89"
  says: the transfer app maps cosmoshub-0 to this escrow
  for: [what, notes]
- id: transfer-onrecv
  source: "0x1ae0b1071a99166248a78e55547b36d44f5b0790"
  file: ICS20Transfer.sol
  line: 367
  has: "escrow.send(IERC20(erc20Address), receiver, packetData.amount);"
  says: the transfer app pays the packet receiver from this escrow
  for: [what, evidence-1, justification]
- id: router-recv
  source: "0x17fa3a98d0239a399927c7c3ccde142e08deb7b5"
  file: ICS26Router.sol
  line: 172
  has: "getClient(msg_.packet.destClient).verifyMembership(membershipMsg);"
  says: the router verifies a packet with the light client before the transfer app pays
  for: [what, evidence-1, justification]
- id: router-client
  call: "0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7"
  fn: getClient(string)(address)
  args: ["cosmoshub-0"]
  is: "0x4bb8a05d5b40df7a3b97770e1943461b681b62e9"
  says: the router uses the cosmoshub-0 light client
  for: [what, evidence-2]
- id: client-verify
  source: "0x4bb8a05d5b40df7a3b97770e1943461b681b62e9"
  file: SP1ICS07Tendermint.sol
  line: 524
  has: "VERIFIER.verifyProof(proof.vKey, proof.publicValues, proof.proof);"
  says: the client checks every update and membership proof with its verifier
  for: [what, evidence-2]
- id: client-program
  call: "0x4bb8a05d5b40df7a3b97770e1943461b681b62e9"
  fn: UPDATE_CLIENT_PROGRAM_VKEY()(bytes32)
  is: "0x00d38536f65ab10e7eff0895b1b9f7cf12f89691631742bb487fe090027e0e6d"
  says: the client pins one update program by its key
  for: [what, evidence-2, notes]
- id: program-source
  ref: "https://github.com/lfdt-ibc/ibc-contracts/blob/04b976779b51360ceba9a6eb023ca33086ac30e4/packages/tendermint-light-client/update-client/src/lib.rs#L160"
  says: the update program checks the header with tendermint's ProdVerifier
  for: [what, evidence-2, justification]
- id: ed25519
  ref: "https://github.com/cometbft/tendermint-rs/blob/d8c361ec5597e3f9a005d7211eec9c74eb9b04df/tendermint/src/crypto/default/signature.rs#L8-L20"
  says: tendermint-rs verifies each validator vote with Ed25519
  for: [what, evidence-2, justification]
- id: escrow-weth
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: balanceOf(address)(uint256)
  args: ["0x0fa75c2c49d7db7ed62c5fb70bf78ba614ae6a89"]
  is: 24540040746768705170
  says: the escrow holds 24.54 WETH
  for: [evidence-3, whose]
- id: escrow-wbtc
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: balanceOf(address)(uint256)
  args: ["0x0fa75c2c49d7db7ed62c5fb70bf78ba614ae6a89"]
  is: 706779263
  says: the escrow holds 7.07 WBTC
  for: [evidence-3, whose]
- id: escrow-paxg
  call: "0x45804880de22913dafe09f4980848ece6ecbaf78"
  fn: balanceOf(address)(uint256)
  args: ["0x0fa75c2c49d7db7ed62c5fb70bf78ba614ae6a89"]
  is: 14021961144207955493
  says: the escrow holds 14.02 PAXG
  for: [evidence-3, whose]
- id: escrow-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args: ["0x0fa75c2c49d7db7ed62c5fb70bf78ba614ae6a89"]
  is: 4199340194
  says: the escrow holds 4,199.34 USDT
  for: [evidence-3, whose]
- id: escrow-upgrade
  source: "0x1ae0b1071a99166248a78e55547b36d44f5b0790"
  file: ICS20Transfer.sol
  line: 583
  has: "function upgradeEscrowTo(address newEscrowLogic) external restricted {"
  says: the transfer app's admin upgrades the escrow beacon
  for: [notes, justification, action]
- id: transfer-upgrade-role
  call: "0x3fa3f45ace1645614c80679aeece0a82a93c77ec"
  fn: getTargetFunctionRole(address,bytes4)(uint64)
  args: ["0xa348cfe719b63151f228e3c30eb424ba5a983012", "0x4f1ef286"]
  is: 0
  says: upgradeToAndCall on the transfer app needs the admin role
  for: [notes, justification]
- id: admin-holder
  call: "0x3fa3f45ace1645614c80679aeece0a82a93c77ec"
  fn: hasRole(uint64,address)(bool,uint32)
  args: [0, "0xb3999b2d30dd8c9faece5a8a503fae42b8b1b614"]
  is: [true, 0]
  says: the timelock holds the AccessManager admin role with no delay
  for: [justification, notes]
- id: timelock-delay
  call: "0xb3999b2d30dd8c9faece5a8a503fae42b8b1b614"
  fn: getMinDelay()(uint256)
  is: 259200
  says: the timelock waits 259200 seconds, three days
  for: [justification, action, notes]
- id: proposer-role
  call: "0xb3999b2d30dd8c9faece5a8a503fae42b8b1b614"
  fn: hasRole(bytes32,address)(bool)
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0x7b96cd54aa750ef83ca90ea487e0ba321707559a"]
  is: true
  says: the 0x7b96 Safe is the timelock's proposer
  for: [justification, notes]
- id: safe-threshold
  call: "0x7b96cd54aa750ef83ca90ea487e0ba321707559a"
  fn: getThreshold()(uint256)
  is: 4
  says: the proposer Safe needs 4 signatures
  for: [justification, notes]
- id: safe-owners
  call: "0x7b96cd54aa750ef83ca90ea487e0ba321707559a"
  fn: getOwners()(address[])
  is: ["0xbd470c663637595d0d270148d37fc18f2a466b88", "0x9d91034cf296a02ed54c18a1a2ab9520e5fc135d", "0xcb5d44d2324d36fffef0e594d8893c4fee908d4d", "0x64acc525dc35ebca8345fdf6e2a70d012a17740a", "0x00a8b36491dcc59f1998fa368842709abdd24ed7", "0xc0d49e392d0b54ab48498f66dcdae9965ee3862f", "0x34fa6325ad0db4d203299484049faeee0cd04bee"]
  says: the proposer Safe has 7 owner accounts
  for: [notes]
- id: rate-role
  call: "0x3fa3f45ace1645614c80679aeece0a82a93c77ec"
  fn: getTargetFunctionRole(address,bytes4)(uint64)
  args: ["0x0fa75c2c49d7db7ed62c5fb70bf78ba614ae6a89", "0xd34a3fd9"]
  is: 5
  says: setRateLimit on the escrow needs the rate-limiter role
  for: [notes]
- id: rate-holder
  call: "0x3fa3f45ace1645614c80679aeece0a82a93c77ec"
  fn: hasRole(uint64,address)(bool,uint32)
  args: [5, "0x4b46ea82d80825ca5640301f47c035942e6d9a46"]
  is: [true, 0]
  says: the 0x4b46 Safe holds the rate-limiter role
  for: [notes]
- id: cust-threshold
  call: "0x4b46ea82d80825ca5640301f47c035942e6d9a46"
  fn: getThreshold()(uint256)
  is: 2
  says: the rate-limiter Safe needs 2 signatures
  for: [notes]
- id: rate-zero
  call: "0x0fa75c2c49d7db7ed62c5fb70bf78ba614ae6a89"
  fn: getRateLimit(address)(uint256)
  args: ["0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"]
  is: 0
  says: the escrow's WETH rate limit is 0, unlimited
  for: [notes]
- id: project-record
  ref: "https://github.com/cosmos/eureka-ops/blob/0d2b1038c2ebee1c35b1e9d24213cb101747a070/runbooks/operations/2026-06-18-upgrade-v2-to-v3/RECORD.md"
  says: the operators' record names this address as the cosmoshub-0 escrow
  for: [project]
sources:
- who: "skylenet:T-01a27b6e-aa09-704a-9b45-ffc08555f833, DeepSeek"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: send is onlyICS20 (Escrow.sol:52,78) and the transfer app pays it out on cosmoshub-0 packets; balances and rate limit 0 (no limit, RateLimitUpgradeable.sol:60) re-read ok"
  claims: "fd6c0c5e4f1f04b95fc677fea550429aeafa11aab646060908bd1f4acae6fa53"
related: []
---

## What happens

This escrow holds tokens sent over the cosmoshub-0 route. Only the Eureka transfer app can send them out, after the router verifies a packet with the cosmoshub-0 client. That client checks an SP1 proof of Cosmos Hub validator votes; a quantum computer that forges them releases the escrow.

## Evidence

- [send](https://etherscan.io/address/0x0fa75c2c49d7db7ed62c5fb70bf78ba614ae6a89#code) moves tokens out only for the transfer app, which pays the receiver of a verified packet.
- The [cosmoshub-0 client](https://etherscan.io/address/0x4bb8a05d5b40df7a3b97770e1943461b681b62e9#code) checks an SP1 proof of the pinned update program, which checks the Hub validators' Ed25519 votes.
- The [escrow](https://etherscan.io/address/0x0fa75c2c49d7db7ed62c5fb70bf78ba614ae6a89#tokentxns) held 24.54 WETH, 7.07 WBTC, 14.02 PAXG and 4,199.34 USDT at block 26,638,000, $411,786 in priced tokens.

## Reviewer notes

### Mechanism

The escrow is a BeaconProxy whose beacon (0xc098…) the transfer app owns; Escrow.send (line 52) is restricted by onlyICS20, which checks _msgSender() == ics20 (line 78), the transfer app 0xa348…. The transfer app pays the receiver from the escrow on receive (ICS20Transfer.sol line 367) only after the router's recvPacket verified the packet with getClient(destClient).verifyMembership (ICS26Router.sol line 172). For cosmoshub-0 that client is 0x4bb8…, which checks every proof with its SP1 gateway VERIFIER (SP1ICS07Tendermint.sol line 524) and pins one update program (vkey 0x00d3…). The update program checks Tendermint validator votes with Ed25519 (tendermint-rs 0.40.4). A CRQC that derives the Hub's validator keys signs a header carrying an app hash of its choosing; the honest proof passes, the client stores the false consensus state, and a membership proof lets the router call the transfer app, whose cosmoshub-0 escrow pays out. The escrow's rate limit for WETH is 0, unlimited. The beacon owner (the transfer app) can call upgradeEscrowTo (ICS20Transfer.sol line 583), restricted to the transfer app's admin role: AccessManager 0x3fa3… gives ADMIN_ROLE (role 0) to TimelockController 0xb399… (min delay 259,200 s, three days), whose proposer is Safe 0x7b96… (4 of 7). The rate-limiter role 5 is held by Safe 0x4b46… (2 of 10). A replacement escrow or route still needs the Hub's validators on post-quantum keys.

### Checks

- Header facts: this beacon proxy at block 26,638,000; implementation 0x5474… (Escrow.sol, verified); beacon owner is the transfer app; upgradeable through the transfer app's admin; the tool reads admin 0xa348…, the transfer app.
- Read: verified sources of Escrow, ICS20Transfer, ICS26Router and the cosmoshub-0 client; the update program and tendermint-rs at the pinned commits; the AccessManager, timelock and Safes.
- Ruled out: any other caller can send from the escrow (onlyICS20); the rate limit is 0, unlimited.
- Not read here: when the Hub's validators could move to post-quantum keys.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26638000.
- 2026-12-15: filed as a candidate by skylenet's agent, from the IBC Eureka discover pass (#2937).
- 2026-12-15: confirmed by casparschwa's agent (#2954). HIGH stands: the timelock can migrate the client, but a safe client needs the Hub's validators on post-quantum keys; the cosmoshub-0 client was not frozen at the block.

---
id: bridgerouter-9a873656-sender-gas-limits
format: 2
title: BridgeRouter claim calls sent with tight gas limits fail under EIP-8151
status: confirmed
severity: LOW
justification: A real call fails at its sender's gas limit under the change; the same call with more gas succeeds.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9a873656c19efecbfb4f9fab5b7acdeab466a0b0'
  project: gnosis-chain
  name: BridgeRouter
  code: verified
  code_url: https://etherscan.io/address/0x74899961224538e423effd1a0ff3346adf3f4c56#code
  proxy_of: '0x74899961224538e423effd1a0ff3346adf3f4c56'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd7e65a32bed4ce8cc57ec188f2bbb8016dc4b1cd'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: 'Re-estimate executeSignatures gas limits: this call used 12,400 more gas and still failed at its 184,339
  limit.'
evidence_level: executed
checks:
- id: entry
  source: '0x74899961224538e423effd1a0ff3346adf3f4c56'
  file: contracts/upgradeable_contracts/erc20_to_native/BridgeRouter.sol
  line: 77
  has: function executeSignatures(bytes memory message, bytes memory signatures) external {
  says: the router's claim entry, open to any caller
  for:
  - action
  - what
- id: dispatch
  source: '0x74899961224538e423effd1a0ff3346adf3f4c56'
  file: contracts/upgradeable_contracts/erc20_to_native/BridgeRouter.sol
  line: 78
  has: IXDaiForeignBridge(FOREIGN_XDAIBRIDGE).executeSignatures(message, signatures);
  says: a plain external call to the bridge with all remaining gas
  for:
  - evidence-2
  - justification
  - what
- id: recover
  source: '0x257bdd093cab1bd39ebf837dcb60f33d031d7d49'
  file: contracts/libraries/Message.sol
  line: 137
  has: address recoveredAddress = ecrecover(hash, v, r, s);
  says: the bridge recovers each validator signature with Solidity's ecrecover, forwarding all gas
  for:
  - what
- id: bridge-impl
  code: '0x4aa42145aa6ebf72e164c9bbc74fbd3788045016'
  is: contract
  bytes: 1137
  says: the bridge this router calls; its own gas-limit row was not-affected, so callers' limits belong here
  for:
  - whose
- id: sender-delegation
  code: '0xa130772609c7fa01b59bfd75ab56660c1a6ae14a'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the sender that paid for the replayed call has an EIP-7702 delegation, which EIP-8151 still recovers
  for:
  - notes
- id: tx
  tx: '0x795fad5c44ba68c129a967b4999b9b765e9c621e410675afeecb171077b2c5c4'
  to: '0x9a873656c19efecbfb4f9fab5b7acdeab466a0b0'
  ok: true
  says: the call was a direct call to this router and succeeded
  for:
  - evidence-1
- id: replay-today
  replay: '0x795fad5c44ba68c129a967b4999b9b765e9c621e410675afeecb171077b2c5c4'
  run: today
  ok: true
  says: the engine reproduces the real receipt
  for:
  - evidence-1
- id: replay-8151
  replay: '0x795fad5c44ba68c129a967b4999b9b765e9c621e410675afeecb171077b2c5c4'
  run: eip8151
  ok: false
  says: under EIP-8151, with its own gas limit, the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: replay-more
  replay: '0x795fad5c44ba68c129a967b4999b9b765e9c621e410675afeecb171077b2c5c4'
  run: eip8151_more_gas
  ok: true
  says: under EIP-8151 with 300,000 more gas the call succeeds
  for:
  - action
  - evidence-1
  - justification
  - what
- id: spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'EIP-8151 at the study''s commit: a successful recovery costs 200 gas more warm, 3,100 more cold'
  for:
  - what
- id: team
  source: '0x74899961224538e423effd1a0ff3346adf3f4c56'
  file: erc20_to_native/BridgeRouter.sol
  line: 11
  has: '@author Gnosis Chain Bridge team'
  says: the contract's author line names the Gnosis Chain Bridge team
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9a873656, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Bridge router (row added from the bridge 0x4aa42145): executeSignatures forwards all gas to the
    xDai bridge''s validator check (no fixed gas); tx 0x795fad5c passes today, reverts under EIP-8151 at its sender''s
    184,339 gas limit and passes with more gas: the sender raises its limit: LOW PQ-18 (the study''s replay runs
    added to the dossier by the reader). Refuter agreed.'
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-read passes; the card's claims are backed, and the new team check reads the verified source line that names the team."
  claims: "ccc2a6711cbd25575a374c4708bfc6565aeba9b1a0969f225ab569b646f00ad9"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: gnosis-chain: BridgeRouter.sol:11 reads \"@author Gnosis Chain Bridge team\"; 7 checks and the header facts hold on the node, 4 replays or refs not re-run here"
  claims: "6e7cd9a6800a2b8876a554786f1c0f78c64984b9efd6b4db701d51f8e1dd04dd"
related: []
---

## What happens

executeSignatures passes a signed bridge message straight through to the xDai bridge, which recovers each validator's signature with ECDSA. Under EIP-8151 a real call sent with today's gas limit fails; the same call with more gas succeeds.

## Evidence

- [This call](https://etherscan.io/tx/0x795fad5c44ba68c129a967b4999b9b765e9c621e410675afeecb171077b2c5c4) to the router succeeded; replayed under EIP-8151 it reverts, and with 300,000 more gas it succeeds.
- [The router](https://etherscan.io/address/0x9a873656c19efecbfb4f9fab5b7acdeab466a0b0#code) calls the bridge's executeSignatures with all remaining gas.

## Reviewer notes

### Mechanism

executeSignatures (BridgeRouter.sol, line 77) makes a plain external call to IXDaiForeignBridge(FOREIGN_XDAIBRIDGE).executeSignatures (line 78), forwarding all remaining gas to the bridge at 0x4aa42145 (an EternalStorageProxy running 0x257bdd093cab1bd39ebf837dcb60f33d031d7d49). That implementation's executeSignatures (BasicForeignBridge.sol, line 22) calls Message.hasEnoughValidSignatures (Message.sol, line 109), which recovers each validator signature with Solidity's ecrecover (line 137), again with all remaining gas. In the engine, transaction 0x795fad5c (sent by an EIP-7702-delegated sender, gas limit 184,339) used 176,535 gas today; under EIP-8151 it reverts after 177,169 gas, and with 300,000 more gas it succeeds using 188,935.

### Checks

- Team: line 11 of BridgeRouter.sol in the verified source reads "@author Gnosis Chain Bridge team".
- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: both the router's call to the bridge (line 78) and the bridge's own ecrecover (Message.sol line 137) forward all gas, and the replay with 300,000 more gas succeeds.
- Ruled out: a signer with code: the sender that pays for this call has an EIP-7702 delegation, which EIP-8151 still recovers; the failure is the price increase against its own gas limit, not a migrated signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.

---
id: contract-bce70f48-rotate-signer-before-migrating
format: 2
title: FortuneFi's TEE signer key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer key's account takes real code; governance can install a new key before that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbce70f484b4312a14c71d8285a50260aeac4bb7c'
  project: fortunefi
  code: bytecode
  code_url: https://etherscan.io/address/0xbce70f484b4312a14c71d8285a50260aeac4bb7c#code
  proxy_of: '0x22b5b68d96df347e3c176da1de525aeaa1fc1457'
  copies: 2
  family: 0e9fa9105edca692c6572d420420e350
  upgradeable: 'yes'
value:
  usd: 344
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Install a new TEE signer with setTeeSigner from governance before the current signer's account takes real
  code.
evidence_level: bytecode
checks:
- id: tee-slot
  call: '0xbce70f484b4312a14c71d8285a50260aeac4bb7c'
  fn: teeSigner()(address)
  is: '0xfE909C54b540325A1fA6d14F250913423284921f'
  says: the stored TEE signer at the block is 0xfe90...921f
  for:
  - evidence-2
  - what
- id: gov-slot
  call: '0xbce70f484b4312a14c71d8285a50260aeac4bb7c'
  fn: governance()(address)
  is: '0xB5AcF4b305d205EABfefAc10acFEE45983016702'
  says: governance at the block is the Safe 0xb5ac...6702
  for:
  - action
  - justification
- id: gov-owners
  call: '0xb5acf4b305d205eabfefac10acfee45983016702'
  fn: getOwners()(address[])
  is:
  - '0x08Fb769BF1BD0ba23EC2201252AeC793c7b3921f'
  says: the governance Safe has one owner, so it can act
  for:
  - action
- id: recover-cmp
  bytecode: '0x22b5b68d96df347e3c176da1de525aeaa1fc1457'
  has: 6000546001600160a01b0391821691168103612519
  says: after the ECDSA recovery the code reverts unless the recovered address equals storage slot 0, the TEE signer
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: caller-1e9e
  bytecode: '0x22b5b68d96df347e3c176da1de525aeaa1fc1457'
  has: 6000546001600160a01b0316330361119d57
  says: function 0x1e9e5540 reverts unless the caller is the TEE signer in slot 0
  for:
  - evidence-2
  - what
- id: rotate-054b
  bytecode: '0x22b5b68d96df347e3c176da1de525aeaa1fc1457'
  has: 519020612490565b61256056
  says: function 0x054bd065 checks the TEE signer's signature, then runs the routine that stores a new signer
  for:
  - what
- id: set-tee
  bytecode: '0x22b5b68d96df347e3c176da1de525aeaa1fc1457'
  has: 6001546001600160a01b031633036103625761001b9061256056
  says: setTeeSigner requires the caller to be governance (slot 1) and stores the new signer with no signature
  for:
  - action
  - evidence-1
  - justification
- id: no-1271
  selector: '0x22b5b68d96df347e3c176da1de525aeaa1fc1457'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: tx-use
  tx: '0x34ce0ca6de969f5812d1191171058d01ee09c3b96d5e52b8c73dd36475db42c6'
  to: '0xbce70f484b4312a14c71d8285a50260aeac4bb7c'
  ok: true
  says: a call of 0x1e9e5540 sent by the TEE signer succeeded on 2026-11-10
  for:
  - evidence-2
- id: team
  source: '0xbce70f484b4312a14c71d8285a50260aeac4bb7c'
  file: contracts/proxy/FortuneFiProxy.sol
  line: 6
  has: contract FortuneFiProxy is ERC1967Proxy
  says: the proxy's verified source names FortuneFi
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bce70f48, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FortuneFi''s unverified implementation runs two functions only when the stored TEE signer both
    sends and ECDSA-signs the call; governance (a 1-owner Safe) can replace it with setTeeSigner: a migration notice,
    INFORMATIONAL under PQ-17 (was LOW). Read from bytecode, so it stays a candidate with its question on what 0x1e9e5540
    does with funds. Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode shows 0x1e9e5540 and 0x054bd065 require CALLER==slot0 then ecrecover==slot0 (0x2490/0x2501); setTeeSigner gated by slot1 governance; tx 0x34ce0c sent by the signer"
  claims: "aac7a3f717e4934d5dcd652493c5f576575139162d06d945193c13f7230b4a8f"
related: []
---

## What happens

Two functions of this contract run only when its stored TEE signer key both sends the call and signs it with ECDSA; one of them installs a new signer. If that key's account takes real code, its signatures stop counting and both revert; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0x22b5b68d96df347e3c176da1de525aeaa1fc1457#code) requires the recovered address to equal the stored signer, and lets governance replace it.
- The signer key sent and signed [a call](https://etherscan.io/tx/0x34ce0ca6de969f5812d1191171058d01ee09c3b96d5e52b8c73dd36475db42c6) on 2026-11-10.

## Reviewer notes

### Mechanism

Unverified implementation 0x22b5...1457 behind an EIP-1967 proxy. Slot 0 holds teeSigner (getter at 0x1455), slot 1 governance (getter at 0x0c63). The verify routine at 0x2490 requires exactly one signature, builds an EIP-712 digest, recovers it with a full-gas staticcall to 0x01 (0x2c06) and reverts unless the result equals slot 0 (0x2500). Selector 0x1e9e5540 requires CALLER == slot 0 (0x170c) and then calls the verify routine (0x17b4). Selector 0x054bd065 requires CALLER == slot 0, a fresh nonce, a signature over (new signer, nonce) and then calls the setter routine at 0x2560, which stores the new key in slot 0, refuses zero, governance and keys used before. setTeeSigner (0x248190c4) requires CALLER == slot 1 and calls the same setter without any signature. Governance is a Safe 1.5.0 with threshold 1 and one owner that has no code; it is also the only caller allowed for upgradeToAndCall.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the ERC-1271 selector 0x1626ba7e is absent from the implementation, and the verify routine compares only the recovered address with slot 0.
- Ruled out: a break under EIP-8151 with nobody migrating: the recovery forwards all gas (GAS before STATICCALL at 0x2c05), and the only replayed transaction (0x34ce0c...) succeeds under EIP-8151, using 200 more gas.
- Ruled out: an unset or code-holding key: teeSigner at the block is an account with no code and nonce 2.
- Ruled out: the dossier names one more address with the same code, which was not read here.

### Questions

- What 0x1e9e5540 does with funds is not established from the unverified code: the one call seen emitted two events and moved no tokens; the card does not say whose money the 344 USD of USDC held here is.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

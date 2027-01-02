---
id: listaoftv2-11632069-dvn-mint
format: 2
title: "Forged bridge messages mint LISTA without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x11632069f202b06d5ff56aeb4aabd0662dd1933b"
  name: "ListaOFTv2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x11632069f202b06d5ff56aeb4aabd0662dd1933b#code
  proxy_of: "0xa87f9defdc7898720de4931fb5738e604d3c2e5c"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xa18ae79aeda3e711e0cd64cfe1cd06402d400d61"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Require a verifier that checks post-quantum signatures on every route, once one exists."
evidence_level: executed
checks:
- id: "mint"
  source: "0xa87f9defdc7898720de4931fb5738e604d3c2e5c"
  file: "node_modules/@layerzerolabs/oft-evm-upgradeable/contracts/oft/OFTUpgradeable.sol"
  line: 94
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x11632069f202b06d5ff56aeb4aabd0662dd1933b"
  fn: "symbol()(string)"
  is: "LISTA"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x11632069f202b06d5ff56aeb4aabd0662dd1933b"
  fn: "totalSupply()(uint256)"
  is: 2000451082465000000000000
  says: "the supply here is 2,000,451 LISTA"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x11632069f202b06d5ff56aeb4aabd0662dd1933b"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x00000000000000000000000090cb458b2d030c07664384790f2e232a4411df56"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x11632069f202b06d5ff56aeb4aabd0662dd1933b", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000011632069f202b06d5ff56aeb4aabd0662dd1933b0000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff40000000000000000000000003b0531eb02ab4ad72e7a531180beef9493a00dd2000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  says: "a message from BNB Chain counts with one required verifier, and two of 5 optional"
  for: [what, evidence-2, justification]
- id: "quorum-a4fe5a5b"
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-373a6e5c"
  call: "0x373a6e5c0c4e89e24819f00aa37ea370917aaff4"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-3b0531eb"
  call: "0x3b0531eb02ab4ad72e7a531180beef9493a00dd2"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-a59ba433"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-d56e4eab"
  call: "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x11632069f202b06d5ff56aeb4aabd0662dd1933b"]
  is: "0xa18ae79aeda3e711e0cd64cfe1cd06402d400d61"
  says: "this account may change the verifiers"
  for: [justification, action, what, evidence-2]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000011632069f202b06d5ff56aeb4aabd0662dd1933b000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff40000000000000000000000003b0531eb02ab4ad72e7a531180beef9493a00dd2000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  from: "0xa18ae79aeda3e711e0cd64cfe1cd06402d400d61"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action, what, evidence-2]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000011632069f202b06d5ff56aeb4aabd0662dd1933b000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff40000000000000000000000003b0531eb02ab4ad72e7a531180beef9493a00dd2000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0xa18ae79aeda3e711e0cd64cfe1cd06402d400d61"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "owner"
  call: "0x11632069f202b06d5ff56aeb4aabd0662dd1933b"
  fn: "owner()(address)"
  is: "0xa18ae79aeda3e711e0cd64cfe1cd06402d400d61"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/67e6cbe6f4574a4bfe01c57a2a70042be5c5c2af/message-minters-below-31/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/67e6cbe6f4574a4bfe01c57a2a70042be5c5c2af/message-minters-below-31/MintersBelow31.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "routes"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/05a33d1ecb4da6beccc90e58889380ec2e97e2a7/minter-homes-7552/routes.txt"
  says: "every chain with a peer at the block, the verifiers each route needs and the fewest of their keys"
  for: [what, notes]
- id: "routes-script"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/05a33d1ecb4da6beccc90e58889380ec2e97e2a7/minter-homes-7552/rt.py"
  says: "the script that read them"
  for: [notes]
- id: "home"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/05a33d1ecb4da6beccc90e58889380ec2e97e2a7/minter-homes-7552/README.md"
  says: "where forged LISTA can go: the originals locked at the other end, paid to whoever sends the token home"
  for: [what, notes]
- id: "home-data"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/05a33d1ecb4da6beccc90e58889380ec2e97e2a7/minter-homes-7552/peers.txt"
  says: "what the other chains answered"
  for: [notes]
- id: "home-release"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/05a33d1ecb4da6beccc90e58889380ec2e97e2a7/minter-homes-7552/release.txt"
  says: "the lockbox pays what it locks on a message from this token, and refuses more"
  for: [notes]
- id: "send-home"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/05a33d1ecb4da6beccc90e58889380ec2e97e2a7/minter-homes-7552/sendout.txt"
  says: "what is locked there can be sent from here"
  for: [notes]
- id: "tl-delay"
  call: "0xa18ae79aeda3e711e0cd64cfe1cd06402d400d61"
  fn: "getMinDelay()(uint256)"
  is: 86400
  says: "the timelock waits a day before it runs a call"
  for: [what, evidence-2, notes]
- id: "tl-proposer"
  call: "0xa18ae79aeda3e711e0cd64cfe1cd06402d400d61"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0x08ae09467ff962af105c23775b9bc8eaa175d27f"]
  is: true
  says: "the Safe may ask the timelock for a call"
  for: [what, evidence-2, notes]
- id: "tl-executor"
  call: "0xa18ae79aeda3e711e0cd64cfe1cd06402d400d61"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0x08ae09467ff962af105c23775b9bc8eaa175d27f"]
  is: true
  says: "the Safe may run it after the delay"
  for: [notes]
- id: "tl-admin-gone"
  call: "0xa18ae79aeda3e711e0cd64cfe1cd06402d400d61"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xd7e38800201d6a42c408bf79d8723740c4e7f631"]
  is: false
  says: "the admin granted at deployment to another account was revoked"
  for: [notes]
- id: "roles"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/05a33d1ecb4da6beccc90e58889380ec2e97e2a7/minter-homes-7552/roles.txt"
  says: "every role the timelock granted or revoked, from its logs"
  for: [notes]
- id: "safe-threshold"
  call: "0x08ae09467ff962af105c23775b9bc8eaa175d27f"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the Safe needs three owners"
  for: [what, evidence-2, notes]
- id: "safe-owners"
  call: "0x08ae09467ff962af105c23775b9bc8eaa175d27f"
  fn: "getOwners()(address[])"
  is: ["0x3fc791a56f99da498dfddac14e4081737d9f4d07", "0x0cd8aef58e65c201835506291305f9529e7d1a12", "0x7b1184b1e0b58c16586bfdf4e410e7b72b8c7592", "0x2009337fd3f640768f07cdf1c28aa7f94ab396ff", "0x38a750e77038f35578e19c680c67a694241633e2", "0xab80a862ff1c4cc2eb694a79c6c6c2fe07a71f32"]
  says: "the Safe's six owners"
  for: [evidence-2, notes]
- id: "signer-1-sent"
  nonce: "0x38a750e77038f35578e19c680c67a694241633e2"
  min: 17
  says: "transactions one owner has sent, so its key has signed"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d5ba-dc5c-7390-a76c-4dba9746ddbb, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: route needs 3 keys (a4fe5a5b q1 + two single-key optionals); only proposer/executor is a 3-of-6 Safe (roles.txt, hasRole), 86,400 s delay; release.txt pays 2,000,451 LISTA"
  claims: "08dd7627086f6c52da901062c6ab07abe626070da8c667b023e9145b4b2d624b"
- who: "skylenet:T-01a2d5ba-dc5c-7390-a76c-4dba9746ddbb, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: route needs 3 keys (a4fe5a5b q1 + two single-key optionals); only proposer/executor is a 3-of-6 Safe (tl-proposer, tl-executor, roles.txt), 86,400 s delay; release.txt pays 2,000,451 LISTA"
  claims: "54d52640435a8fbd6ded647bdb9c65c97c526695ce371b6184e42b58c992d714"
related: []
---

## What happens

This LayerZero bridge mints LISTA when a message from BNB Chain says so. Three forged verifier keys are enough; switching the verifiers takes as many, three keys of the Safe behind its timelock, and a day. Sent home to BNB Chain, forged LISTA releases the 2.0 million LISTA locked there.

## Evidence

- [Its code](https://etherscan.io/address/0xa87f9defdc7898720de4931fb5738e604d3c2e5c#code) mints whatever amount a delivered message states.
- [A timelock](https://etherscan.io/address/0xa18ae79aeda3e711e0cd64cfe1cd06402d400d61) run by [a 3-of-6 Safe](https://etherscan.io/address/0x08ae09467ff962af105c23775b9bc8eaa175d27f) may replace the verifiers a day after it is asked. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/67e6cbe6f4574a4bfe01c57a2a70042be5c5c2af/message-minters-below-31/run-1.txt), test keys in the verifiers' place mint 2,000,451 LISTA, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFTUpgradeable.sol line 94.

Routes and the fewest keys each needs (routes): BNB Chain: three keys. Who can change it: 0xa18ae79a, a timelock that waits 86,400 seconds (tl-delay), sets the verifiers (switch; refused from another account). Its one proposer and executor is 0x08ae0946 (tl-proposer, tl-executor, tl-admin-gone, roles), a Safe that needs 3 of its 6 owners (safe-threshold, safe-owners); one of them, 0x38a750e7, has sent transactions (signer-1-sent).

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 203 bytes
- EIP-1967 implementation slot at block 26,740,000: 0xa87f9defdc7898720de4931fb5738e604d3c2e5c
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,740,000: 0xa18ae79aeda3e711e0cd64cfe1cd06402d400d61
- the verified source of 0xa87f9defdc7898720de4931fb5738e604d3c2e5c can upgrade: _authorizeUpgrade in ListaOFTv2 does not always revert
- Sourcify for 0x11632069f202b06d5ff56aeb4aabd0662dd1933b: verified, name ERC1967Proxy
- Sourcify for 0xa87f9defdc7898720de4931fb5738e604d3c2e5c: verified, name ListaOFTv2
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Every LayerZero v2 chain id from 30100 to 30459 read for a peer at block 26,740,000 (routes).
- Fewest keys: 3, through BNB Chain; the switch: three keys of the Safe and a day, no fewer than the route.
- Runs: BNB Chain (run). Not run: a pause by the team.
- Where forged LISTA can go: its lockbox on BNB Chain, 0x90cb458b, pays the 2,000,451.08 LISTA it locks to whoever sends LISTA home, and refuses one unit more, another sender or another caller (home). Transfers home are capped at 200,000 LISTA each, 400,000 per address and 8 million a day: 200,000 passed and 200,001 was refused, so what is locked can leave in a day from five addresses (send-home). That message home is genuine.
- Worth: about $149,000 at a market price that no feed here checks, under $1 million, so `value.basis` stays `held` and `value.usd` leaves it out.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by skylenet:T-01a2d5ba-dc5c-7390-a76c-4dba9746ddbb (#7552): every open route read; the front gives the fewest forged keys by either path, the weakest route or switching the verifiers first (#7194), and where forged tokens can go.

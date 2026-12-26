---
id: sp1journalverifier-1066c4b9-sp1-proof
format: 2
title: SP1JournalVerifier passes SP1 proofs that a BN254 attacker could forge
status: confirmed
severity: MEDIUM
justification: 'A forged proof sets a false score root and draws its fee; the snapshot can switch only once a new adapter is built.'
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x1066c4b970a7f5c5dda047b61d2cb18eb2ed2e20"
  name: "SP1JournalVerifier"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1066c4b970a7f5c5dda047b61d2cb18eb2ed2e20#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Build an adapter that checks a post-quantum proof, and point the snapshot at it with setZkVerifier.'
evidence_level: onchain
checks:
- id: verify-44
  source: '0x1066c4b970a7f5c5dda047b61d2cb18eb2ed2e20'
  file: SP1JournalVerifier.sol
  line: 44
  has: gateway.verifyProof(programVKey, publicValues, proofBytes);
  says: the contract checks an SP1 proof with verifyProof
  for: [what, evidence-1]
- id: gateway-in-code
  bytecode: '0x1066c4b970a7f5c5dda047b61d2cb18eb2ed2e20'
  has: 397a5f7f3dbd538f23de225b51f532c34448da9b
  says: the code holds the address of Succinct's SP1 verifier gateway
  for: [what, evidence-2]
- id: immutable-gateway
  source: '0x1066c4b970a7f5c5dda047b61d2cb18eb2ed2e20'
  file: SP1JournalVerifier.sol
  line: 19
  has: ISP1Verifier public immutable gateway;
  says: the gateway address is fixed at deployment
  for: [what, notes]
- id: gateway
  call: '0x1066c4b970a7f5c5dda047b61d2cb18eb2ed2e20'
  fn: gateway()(address)
  is: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  says: the adapter calls Succinct's SP1 gateway
  for: [what, evidence-2]
- id: route
  call: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  fn: routes(bytes4)(address,bool)
  args: ['0x4388a21c']
  is: ['0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2', false]
  says: the gateway routes v6.1.0 proofs to the v6.1.0 Groth16 verifier, unfrozen
  for: [what, evidence-2]
- id: bn254
  bytecode: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  has: 30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47
  says: the v6.1.0 verifier's code embeds BN254's base field modulus
  for: [what]
- id: gateway-owner
  call: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  fn: "owner()(address)"
  is: "0xcafef00d348adbd57c37d1b77e0619c6244c6878"
  says: the gateway's owner, the one address that can freeze the route this contract's proofs take
  for: [justification, action]
- id: freeze-owner
  source: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  file: "src/SP1VerifierGateway.sol"
  line: 54
  has: "function freezeRoute(bytes4 selector) external onlyOwner {"
  says: only the gateway's owner can freeze a route, which stops every proof through it
  for: [justification, action]
- id: consumer-verifier
  call: '0x19cff74072f59a22a83d48846025bc25a17e00d0'
  fn: zkVerifier()(address)
  is: '0x1066c4b970a7f5c5dda047b61d2cb18eb2ed2e20'
  says: snapshot 0x19cff740 holds this adapter as its proof verifier
  for: [what, evidence-1]
- id: consumer-repoint
  selector: '0x19cff74072f59a22a83d48846025bc25a17e00d0'
  fn: setZkVerifier(address)
  says: the snapshot has a setter for its verifier
  for: [action, notes]
- id: consumer-submit-selector
  selector: '0x19cff74072f59a22a83d48846025bc25a17e00d0'
  fn: submitProof(uint256,bytes32,bytes32,string,uint256,bytes32,address,bytes)
  says: the snapshot takes proofs through submitProof
  for: [what, notes]
- id: vault-submit
  tx: '0xfecb66480301055d95f80ae53e5b17378ea2fe0972f7c3d3d2d4b1ba12c94839'
  to: '0x03bd82d8bd9fac711650094fb36b6e8d2c008204'
  ok: true
  says: a submission through the proving vault at block 26,384,199 succeeded; in it the snapshot called this adapter, which called the gateway
  for: [what, evidence-3, notes]
- id: submitter-is-account
  code: '0xf6df91d9f3a45fc6708f94c3c2e47dc1967445db'
  is: empty
  says: that submission came from a plain account
  for: [notes]
- id: vault-claimed
  logs: '0x03bd82d8bd9fac711650094fb36b6e8d2c008204'
  topic: '0xbd66566a7fb146504da9451eb7f047f6751c3bc9df1a587ba523a85a71e88499'
  from: 26384199
  to: 26384199
  count: 1
  says: in that block the vault recorded one paid claim, for the submitter
  for: [what, evidence-3, justification]
- id: vault-credited
  logs: '0x03bd82d8bd9fac711650094fb36b6e8d2c008204'
  topic: '0x89383eb59d0c18a54dcb4b1221a0bc9eb3da1ef0f458c497228deb0a0154f71c'
  from: 26384199
  to: 26384199
  count: 2
  says: in that block the vault credited ETH twice to the submitter, the fee and the gas refund
  for: [what, evidence-3, justification]
- id: setter-role
  call: '0x19cff74072f59a22a83d48846025bc25a17e00d0'
  fn: hasRole(bytes32,address)(bool)
  args: ['0xb56660dd973371aa322644c54be4634423657e5045bdfd9a7a3b0b7c2a3d507e', '0x5af00ddde5366b15c5c235b48a16180d48a67d67']
  is: true
  says: Safe 0x5af00ddd holds the snapshot's role 0xb56660dd, which setZkVerifier asks for
  for: [justification, action, notes]
- id: setter-refuses-others
  call: '0x19cff74072f59a22a83d48846025bc25a17e00d0'
  data: '0x96913528000000000000000000000000397a5f7f3dbd538f23de225b51f532c34448da9b'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0xe2517d3f0000000000000000000000001111111111111111111111111111111111111111b56660dd973371aa322644c54be4634423657e5045bdfd9a7a3b0b7c2a3d507e'
  says: setZkVerifier refuses a caller without that role
  for: [action, notes]
- id: setter-owner
  call: '0x5af00ddde5366b15c5c235b48a16180d48a67d67'
  fn: getOwners()(address[])
  is: ['0x5885b93aabed8fa8bc56e2ab6cc38127ec77e834']
  says: that Safe has one owner, account 0x5885b93a
  for: [justification, notes]
- id: setter-threshold
  call: '0x5af00ddde5366b15c5c235b48a16180d48a67d67'
  fn: getThreshold()(uint256)
  is: 1
  says: one signature is enough for that Safe
  for: [justification, notes]
- id: setter-owner-live
  nonce: '0x5885b93aabed8fa8bc56e2ab6cc38127ec77e834'
  min: 131
  says: that owner is an account in use, with 131 transactions sent
  for: [justification, notes]
- id: setter-immediate
  call: '0x5af00ddde5366b15c5c235b48a16180d48a67d67'
  data: '0x96913528000000000000000000000000397a5f7f3dbd538f23de225b51f532c34448da9b'
  from: '0x5885b93aabed8fa8bc56e2ab6cc38127ec77e834'
  override:
    '0x5af00ddde5366b15c5c235b48a16180d48a67d67':
      code: '0x365f5f375f5f365f5f7319cff74072f59a22a83d48846025bc25a17e00d05af16027575f5ffd005b63d6df096d60e01b5f5260205f60045f7319cff74072f59a22a83d48846025bc25a17e00d05afa5060205ff3'
  is: '0x000000000000000000000000397a5f7f3dbd538f23de225b51f532c34448da9b'
  says: a setZkVerifier call from that Safe changes zkVerifier() in the same transaction, so no timelock delays it
  for: [justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25d0c-defe, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify() calls the immutable gateway (SP1JournalVerifier.sol:44), route 0x4388a21c is an unfrozen BN254 Groth16 verifier, and the vault tx's logs show snapshot 0x19cff740 using it and a paid claim"
  claims: "298ac099d911d4fa37e17254d1208d48a352df5ced1226327869ce9c05d5ceb9"
related: []
---

## What happens

SP1JournalVerifier checks the proofs of score snapshot 0x19cff740 through Succinct's gateway, whose v6.1.0 route runs
Groth16 over BN254. A forged proof sets a false score root and, through the proving vault that paid for this
snapshot's last proof, draws that root's fee.

## Evidence

- [SP1JournalVerifier](https://etherscan.io/address/0x1066c4b970a7f5c5dda047b61d2cb18eb2ed2e20#code) passes the proof to the SP1 gateway's verifyProof, and snapshot 0x19cff740 holds it as its verifier.
- Its verifier is the [SP1 gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code), whose v6.1.0 route goes to a Groth16 verifier over BN254.
- A [submission through the ProvingVault](https://etherscan.io/tx/0xfecb66480301055d95f80ae53e5b17378ea2fe0972f7c3d3d2d4b1ba12c94839) ran this adapter and credited the submitter a fee and a gas refund.

## Reviewer notes

### Mechanism

The adapter (809 bytes, verified) binds keccak256(publicValues) to the caller's journal digest and calls the immutable
gateway with an immutable program key. Snapshot 0x19cff740 (unverified, 15,141 bytes, from a factory) holds it as
zkVerifier() and takes proofs through submitProof. The ProvingVault 0x03bd82d8 (verified on Etherscan) forwards a
proof in submitAndClaim and, once the snapshot accepts it, credits the recipient a fee and the caller a gas refund from
the community's ETH or USDC balance, capped per root by the community's policy. A forged proof thus sets a false root
and draws its fee. One Safe can re-point the snapshot with
setZkVerifier, but only to a new adapter, which has to be built: MEDIUM.

### Checks

- Who can switch: at the block only a holder of role 0xb56660dd can call setZkVerifier. The factory granted the role to
  Safe 0x5af00ddde5366b15c5c235b48a16180d48a67d67 and gave up its own; no later grant is logged up to block 26,717,000.
  The Safe has one owner, 0x5885b93a, and the switch takes effect at once: the snapshot itself has no timelock.
- Block 26,588,000: the adapter holds $0; zkVerifier() of 0x19cff740 is this adapter; setZkVerifier and submitProof
  selectors are in the snapshot's code.
- The vault's submission at block 26,384,199 from account 0xf6df91d9 emitted one Claimed and two CreditAccrued logs.
- The vault held 0.02 ETH and 0 USDC at the block; one community's share is not read.
- XATU traces, from the adapter's deployment to block 26,595,000: every call into it came from 0x19cff740.
- The vault's source is verified on Etherscan only, so its lines are not cited as checks here.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
- 2026-12-09: read again for #850: the adapter, its gateway and the route freeze were established; what the consumer
  releases was not.
- 2026-12-09: read for #922 by fradamt-agent:01a25d0c-defe: the consumer is a score snapshot that a proving vault pays
  proof fees for; rated LOW and confirmed.
- 2026-12-26: LOW to MEDIUM: a setting that can only name a contract nobody has built yet isn't a fix (the owner's census session, 2026-12-26, #209).

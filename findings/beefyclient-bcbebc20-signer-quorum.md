---
id: beefyclient-bcbebc20-signer-quorum
format: 2
title: "Snowbridge's Polkadot client trusts forgeable validator signatures"
status: confirmed
severity: MEDIUM
justification: "Forged keys fake any message; no owner exists, but the live validators can pass an upgrade."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f"
  name: "BeefyClient"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f#code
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
action: "Pass an upgrade that points the gateway at a client that checks post-quantum signatures."
evidence_level: source
checks:
- id: "polkadot"
  source: "0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f"
  file: "src/BeefyClient.sol"
  line: 15
  has: "This is a client for verifying BEEFY commitments from the Polkadot network"
  says: "the client verifies BEEFY commitments from the Polkadot network"
  for: [what]
- id: "recover"
  source: "0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f"
  file: "src/BeefyClient.sol"
  line: 313
  has: "if (ECDSA.recover(commitmentHash, proof.v, proof.r, proof.s) != proof.account) {"
  says: "each validator proof is recovered with ECDSA and must equal the account it names"
  for: [evidence-1, what, justification, action, notes]
- id: "sampled"
  source: "0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f"
  file: "src/BeefyClient.sol"
  line: 731
  has: "if (ECDSA.recover(commitmentHash, proof.v, proof.r, proof.s) != proof.account) {"
  says: "every sampled proof of a submission is checked the same way"
  for: [evidence-1, notes]
- id: "set"
  source: "0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f"
  file: "src/BeefyClient.sol"
  lines: [850, 851]
  has: "return SubstrateMerkleProof.verify(vset.root, hashedLeaf, index, vset.length, proof);"
  says: "the proof's account must be a leaf of the validator set's Merkle root"
  for: [what]
- id: "quorum"
  source: "0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f"
  file: "src/BeefyClient.sol"
  line: 644
  has: "return numValidators - (numValidators - 1) / 3;"
  says: "a bitfield must claim two thirds of the set: 334 of the 500 validators"
  for: [what, notes]
- id: "verified"
  source: "0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f"
  file: "src/BeefyClient.sol"
  line: 411
  has: "verifyCommitment(commitmentHash, ticketID, bitfield, vset, proofs);"
  says: "the stored set's proofs are verified before the set is replaced"
  for: [evidence-2, what, justification, action]
- id: "rotate"
  source: "0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f"
  file: "src/BeefyClient.sol"
  lines: [427, 430]
  has: "nextValidatorSet.root = leaf.nextAuthoritySetRoot;"
  says: "submitFinal installs the next set from the signed commitment's leaf"
  for: [evidence-2, what, justification, notes]
- id: "gateway"
  call: "0x27ca963c279c93801941e1eb8799c23f407d68e7"
  fn: "BEEFY_CLIENT()(address)"
  is: "0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f"
  says: "the Snowbridge gateway is configured with this client as its BEEFY light client"
  for: [what, justification, evidence-3, whose, notes]
- id: "gateway-onlyself"
  source: "0x4ad0577c76afaef8aac23c661974340bb131426f"
  file: "src/Gateway.sol"
  lines: [500, 503]
  has: "function v2_dispatchCommand(CommandV2 calldata command, bytes32 origin) external virtual onlySelf"
  says: "the gateway dispatches commands only to itself, from a message it has proven"
  for: [what, evidence-3, notes]
- id: "gateway-upgrade"
  source: "0x4ad0577c76afaef8aac23c661974340bb131426f"
  file: "src/Gateway.sol"
  line: 506
  has: "HandlersV2.upgrade(command.payload);"
  says: "the gateway's upgrade runs as a command inside a proven message"
  for: [what, notes]
- id: "open-final"
  source: "0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f"
  file: "src/BeefyClient.sol"
  line: 393
  has: ") external {"
  says: "submitFinal is external with no sender check"
  for: [what]
- id: "recent"
  tx: "0x0711e60ebea02305cc7001a80ad510561087e4a020ce46933c4e381d834de432"
  ok: true
  says: "the client took a new commitment in block 26,702,367"
  for: [justification, action, notes]
- id: "agentof"
  call: "0x27ca963c279c93801941e1eb8799c23f407d68e7"
  fn: "agentOf(bytes32)(address)"
  args: ["0x81c5ab2571199e3188135178f3c2c8e2d268be1313d029b30f534fa579b69b79"]
  is: "0xd803472c47a87d7b63e888de53f03b4191b846a8"
  says: "the gateway's Asset Hub agent is 0xd803472c..."
  for: [whose, notes]
- id: "agent-eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xd803472c47a87d7b63e888de53f03b4191b846a8"]
  is: 370955963232107835342
  says: "the gateway's Asset Hub agent holds about 371 ETH at the block"
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Checks show ECDSA validator proofs against the stored set, the gateway trusting this client, and gateway upgrades by proven message; MEDIUM fits a governance fix."
  claims: "4273bdeaf03c6436d7946fb883fd30d67b0dfba844e2b5aca4da897ccc989152"
related:
- beefyclient-bcbebc20-rotate-signer-before-migrating
---

## What happens

Snowbridge pays out ETH and tokens on messages proven against this Polkadot light client. It accepts a commitment that two thirds of Polkadot's validators claim and a sample signs with ECDSA. A quantum attacker who derives those keys can fake any message.

## Evidence

- [BeefyClient](https://etherscan.io/address/0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f#code) recovers every validator proof with ECDSA and reverts unless the address equals the account the proof names.
- [submitFinal](https://etherscan.io/address/0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f#code) installs the next validator set only after the proofs verify, so a validator cannot replace its own key.
- Snowbridge's [gateway](https://etherscan.io/address/0x27ca963c279c93801941e1eb8799c23f407d68e7) proves Polkadot messages against this client.

## Reviewer notes

### Mechanism

submitInitial (BeefyClient.sol 279) recovers one validator's proof with ECDSA and takes a bitfield claiming 334 of 500; submitFinal and the Fiat-Shamir path check a random sample the same way and install the next set (427-430). The Snowbridge gateway names this client and pays from its agents; its Asset Hub agent holds about 371 ETH. The gateway upgrades itself by a proven message, so Polkadot's governance can replace the client while its validators sign. Commitments still arrive: one came in block 26,702,367. Rated MEDIUM (exposure rubric, step 3): the fix is a governance message.

### Checks

- eth_getCode at block 26,700,000: 13,352 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f: verified, name BeefyClient
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a few forged keys being enough: the sample is random over 334 claimed validators.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed MEDIUM: the fix is a gateway upgrade by Polkadot governance.

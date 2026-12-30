---
id: vesting-df0eb812-vesting-signer
format: 2
title: IDO Vesting pays any amount a project signer ECDSA key signs
status: confirmed
severity: CRITICAL
justification: "A forged project signer claims any amount of a project's token; no one can replace a signer or the check."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-16
block: 26641000
contract:
  address: "0xdf0eb8122e093e2bbed372c1f0c89657dbee36fd"
  name: "Vesting"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdf0eb8122e093e2bbed372c1f0c89657dbee36fd#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xda5dfc9469196d695b020ee960377a57680bc2a8"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Register no new project here; redeploy with a post-quantum check of project signers.
evidence_level: source
checks:
- id: claim
  source: "0xdf0eb8122e093e2bbed372c1f0c89657dbee36fd"
  file: "contracts/Vesting.sol"
  line: 117
  has: "function claimIDO(uint256 id,uint256 amount,uint256 vestingNumber,uint256 idoNumber,bytes memory signature) external {"
  says: "claimIDO takes the amount from the caller"
  for: [what, evidence-1]
- id: pay
  source: "0xdf0eb8122e093e2bbed372c1f0c89657dbee36fd"
  file: "contracts/Vesting.sol"
  line: 128
  has: "IERC20(idoToken).transfer(sender,amount);"
  says: "it pays that amount of the project's token"
  for: [what, evidence-1]
- id: cmp
  source: "0xdf0eb8122e093e2bbed372c1f0c89657dbee36fd"
  file: "contracts/Vesting.sol"
  line: 151
  has: "require(recoveredAddress!= address(0) && (recoveredAddress == signer), \"INVALID_SIGNATURE\");"
  says: "the project's signer must have signed, recovered with ecrecover"
  for: [what, justification]
- id: register
  source: "0xdf0eb8122e093e2bbed372c1f0c89657dbee36fd"
  file: "contracts/Vesting.sol"
  line: 53
  has: "function registerProject(string memory name, address owner,uint256 totalParticipants) external onlyOwner{"
  says: "the owner registers projects and their signers"
  for: [notes, action]
- id: projects
  storage: "0xdf0eb8122e093e2bbed372c1f0c89657dbee36fd"
  slot: "0x5"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "one project is registered"
  for: [evidence-2, notes]
- id: signer0
  storage: "0xdf0eb8122e093e2bbed372c1f0c89657dbee36fd"
  slot: "0xa6eef7e35abe7026729641147f7915573c7e97b47efa546f5f6e3230263bcb4a"
  is: "0x000000000000000000000000c38b74526c8bf385111e75c5230388b7ec4e8d72"
  says: "project 0's signer"
  for: [what, evidence-2]
- id: signer-code
  code: "0xc38b74526c8bf385111e75c5230388b7ec4e8d72"
  is: empty
  says: "the signer is an account without code"
  for: [evidence-2]
- id: token0
  storage: "0xdf0eb8122e093e2bbed372c1f0c89657dbee36fd"
  slot: "0xa6eef7e35abe7026729641147f7915573c7e97b47efa546f5f6e3230263bcb4b"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "project 0 has no token yet, so nothing can be claimed today"
  for: [evidence-2, notes]
- id: owner
  call: "0xdf0eb8122e093e2bbed372c1f0c89657dbee36fd"
  fn: owner()(address)
  is: "0xda5dfc9469196d695b020ee960377a57680bc2a8"
  says: "the owner"
  for: [action, notes]
- id: not-proxy
  storage: "0xdf0eb8122e093e2bbed372c1f0c89657dbee36fd"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the EIP-1967 implementation slot is empty, so this address is not a proxy"
  for: [upgradeable, notes]
sources:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28275-d602-7285-b849-d9216feca6ba, GLM"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimIDO pays the project-signed amount after ecrecover equals the stored signer, the token slot reads zero, and every check re-ran ok at the block"
  claims: "319db12436db1b3cb8a9c59add5c7927594e7ba1375dac2a4affab637963e871"
- who: "siriusthemaster:reader-5584, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CRITICAL holds: 16 checks pass; claimIDO pays the amount signed by the stored project signer via ecrecover, and no function replaces that signer."
  claims: "0be447317ffa4f64e4cb13a2610418d7797f8b0dbba31f60b82d3d24d6928cb2"
related:
- vesting-df0eb812-fixed-signer
---

## What happens

claimIDO pays the amount named in a claim signed by the project's signer key, checked with ecrecover. A quantum attacker with that key claims all of a project's token once it is deposited. Its one project has no token yet, so the path is dormant.

## Evidence

- [claimIDO](https://etherscan.io/address/0xdf0eb8122e093e2bbed372c1f0c89657dbee36fd#code) pays the signed amount of the project token after ecrecover equals the project signer; no allocation is stored.
- Project 0 stores [signer](https://etherscan.io/address/0xc38b74526c8bf385111e75c5230388b7ec4e8d72) 0xc38b7452 and no token at the block.

## Reviewer notes

### Mechanism

claimIDO(id, amount, vestingNumber, idoNumber, signature) (lines 117-130) requires the project to have a token, hashes (id, sender, amount, vestingNumber, idoNumber), checks it with _validate (ecrecover, line 146, compared at 151) and pays amount of the project token (128). TGE (61-79) sets the token when the project's signer signs a deposit. The owner registers projects with registerProject (53); no function changes a project's signer or withdraws tokens. Tokens can still come in through TGE, and the owner can register more projects. Rated CRITICAL (step 3; the owner's census session, 2026-12-26): a contract that can still take in or release value is rated as if it does.

### Checks

- eth_getCode at block 26,641,000: 6,085 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: the EIP-1967 implementation slot is empty and the code carries no upgrade selector; upgradeable reads no
- owner() at block 26,641,000: 0xda5dfc9469196d695b020ee960377a57680bc2a8
- Sourcify/Blockscout/Routescan for 0xdf0eb8122e093e2bbed372c1f0c89657dbee36fd: verified, name Vesting
- value at block 26,641,000: 0.00 ETH + 0 priced tokens = $0
- Block 26,641,000: one project (slot 5 = 1); its signer 0xc38b74526c8bf385111e75c5230388b7ec4e8d72 (no code); its token slot is zero; owner 0xda5dfc9469196d695b020ee960377a57680bc2a8 (no code).
- Ruled out: an ERC-1271 or other scheme; ecrecover only.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26641000.
- 2026-12-17: judgment written for discover task #3233 by casparschwa's agent.
- 2026-12-17: confirmed; upgradeable read from the empty EIP-1967 slot (task #3245).
- 2026-12-26: MEDIUM to CRITICAL (the owner's census session, 2026-12-26): rated by design, not by what it holds.

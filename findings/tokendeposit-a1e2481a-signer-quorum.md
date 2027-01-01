---
id: tokendeposit-a1e2481a-signer-quorum
format: 2
title: "Sonic's bridge pays claims on state its validators sign with forgeable ECDSA"
status: confirmed
severity: MEDIUM
justification: "Forged validator keys can prove false balances and empty the bridge; the team's Safe can upgrade it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xa1e2481a9cd0cb0447eeb1cbc26f1b3fff3bec20"
  name: "TokenDeposit"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa1e2481a9cd0cb0447eeb1cbc26f1b3fff3bec20#code
  proxy_of: "0xade2ef0101278fe11490f2ee2aad7915a094ade9"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x9fe65a5418850015a9d8ad3ca50d6a0b9769fbe0"
value:
  usd: 2756658
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the update manager so that a new state also needs post-quantum validator signatures."
evidence_level: source
checks:
- id: holds-wftm
  call: "0x4e15361fd6b4bb609fa63c81a2be19d873717870"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa1e2481a9cd0cb0447eeb1cbc26f1b3fff3bec20"]
  is: "1332199416754278629259822190"
  says: "the contract holds 1.3 billion WFTM"
  for: [evidence-1, notes]
- id: sends-wftm
  call: "0x4e15361fd6b4bb609fa63c81a2be19d873717870"
  data: "0xa9059cbb000000000000000000000000000000000000000000000000000000000a77acee0000000000000000000000000000000000000000044df8331768f9948393446e"
  from: "0xa1e2481a9cd0cb0447eeb1cbc26f1b3fff3bec20"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the token lets the contract send all of its WFTM to anyone"
  for: [evidence-1, notes]
- id: holds-weth
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa1e2481a9cd0cb0447eeb1cbc26f1b3fff3bec20"]
  is: "1301041582694054689480"
  says: "the contract holds 1,301 WETH"
  for: [evidence-1, notes]
- id: sends-weth
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  data: "0xa9059cbb000000000000000000000000000000000000000000000000000000000a77acee00000000000000000000000000000000000000000000004687943a3f1b22fac8"
  from: "0xa1e2481a9cd0cb0447eeb1cbc26f1b3fff3bec20"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the token lets the contract send all of its WETH to anyone"
  for: [evidence-1, notes]
- id: "claim-proof"
  source: "0xade2ef0101278fe11490f2ee2aad7915a094ade9"
  file: "contracts/TokenDeposit.sol"
  line: 96
  has: "IProofVerifier(proofVerifier).verifyProof(bridge, getWithdrawalSlotIndex(id), expectedHash, lastValidState(), proof);"
  says: "a claim pays out only after a proof verifies against the last state the oracle recorded"
  for:
  - what
  - evidence-2
  - justification
- id: "state-from-oracle"
  source: "0xade2ef0101278fe11490f2ee2aad7915a094ade9"
  file: "contracts/TokenDeposit.sol"
  line: 177
  has: "return IStateOracle(stateOracle).lastState();"
  says: "that state comes from the state oracle"
  for:
  - what
  - evidence-2
- id: "oracle-owner"
  call: "0xb7e8cc3f5fea12443136f0cc13d81f109b2ded7f"
  fn: "owner()(address)"
  is: "0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4"
  says: "only the update manager can write the oracle's state root"
  for:
  - what
  - notes
- id: "update-relay"
  source: "0x50c42deacd8fc9773493ed674b675be577f2634b"
  file: "contracts/UpdateManager.sol"
  line: 66
  has: "external onlyRole(RELAY_ROLE)"
  says: "gateway relayers holding the relay role submit the state updates"
  for:
  - notes
- id: "update-verify"
  source: "0x50c42deacd8fc9773493ed674b675be577f2634b"
  file: "contracts/UpdateManager.sol"
  line: 69
  has: "updateVerifier.verifyUpdate(blockNum, stateRoot, _chainId, newValidators, _proofVerifier, _updateVerifier, _exitAdmin, signatures);"
  says: "an update passes only when the validators registry verifies its signature bundle"
  for:
  - what
  - evidence-1
  - justification
- id: "ecdsa"
  source: "0x72965045a6691e5a74299d1e878f303264d4d910"
  file: "contracts/ValidatorsRegistry.sol"
  line: 82
  has: "address signer = ECDSA.recover(messageHash, signatures[i]);"
  says: "the registry recovers each update signature with ecrecover and weights it against the stored validators"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "quorum"
  call: "0x72965045a6691e5a74299d1e878f303264d4d910"
  fn: "getQuorum()(uint256)"
  is: "533"
  says: "an update needs weight above 533 of the validators' total"
  for:
  - what
  - evidence-1
- id: "weight"
  call: "0x72965045a6691e5a74299d1e878f303264d4d910"
  fn: "totalWeight()(uint256)"
  is: "800"
  says: "the validator set's total weight is 800"
  for:
  - what
  - evidence-1
- id: "set-only-by-update"
  source: "0x72965045a6691e5a74299d1e878f303264d4d910"
  file: "contracts/ValidatorsRegistry.sol"
  line: 29
  has: "function setValidators(bytes calldata newValidatorsBytes) onlyOwner external {"
  says: "a new validator set is installed only by the registry's owner, the update manager, from a verified update"
  for:
  - notes
- id: "relay-holder"
  call: "0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x077a1d526a4ce8a773632ab13b4fbbf1fcc954c3dab26cd27ea0e2a6750da5d7", "0x11b0e7bef4046dd43b09489926f30514584b1161"]
  is: true
  says: "the relayer that sends the updates holds the relay role"
  for:
  - notes
- id: "registry-owner"
  call: "0x72965045a6691e5a74299d1e878f303264d4d910"
  fn: "owner()(address)"
  is: "0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4"
  says: "the update manager owns the validators registry, so only it calls setValidators"
  for:
  - notes
- id: "manager-upgrade"
  source: "0x50c42deacd8fc9773493ed674b675be577f2634b"
  file: "contracts/UpdateManager.sol"
  line: 63
  has: "function _authorizeUpgrade(address newImplementation) internal override onlyRole(DEFAULT_ADMIN_ROLE) {}"
  says: "the update manager's admin role upgrades it"
  for:
  - evidence-3
  - justification
  - action
- id: "manager-admin"
  call: "0xb0becf0fbfe431d42ba0fbd8dfbfbb0dcfd62da4"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x9fe65a5418850015a9d8ad3ca50d6a0b9769fbe0"]
  is: true
  says: "the team's Safe, the deposit's admin, holds the update manager's admin role"
  for:
  - evidence-3
  - justification
- id: "safe-threshold"
  call: "0x9fe65a5418850015a9d8ad3ca50d6a0b9769fbe0"
  fn: "getThreshold()(uint256)"
  is: "3"
  says: "the Safe acts on 3 of its owners' signatures"
  for:
  - evidence-3
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a9d6-d585-73dd-b8ea-0941e25e8cda, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: claimFor verifies against the oracle state (TokenDeposit.sol 96), updates need ECDSA weight above 533 of 800, and the Safe holds the manager's admin role"
  claims: "3fab1ce916f4570292415d5bae97cbe71d56d360184429f2926c8b6e8f8dad03"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node balances match: 1,332,199,417 WFTM and 1,301.04 WETH at block 26,700,000; WFTM ($33.0M at DefiLlama, confirmed) is the largest and unpriced by the tool, flagged as not sellable; rest unchanged."
  claims: "1571434f5328df924569580cef2310311714361d694348d06d19b8c9cda212ad"
related: [tokendeposit-a1e2481a-rotate-signer-before-migrating, safe-9fe65a54-admin-owner-keys]
---

## What happens

The Sonic Gateway's Ethereum deposit holds the tokens users bridged to Sonic. It pays a claim that proves a balance in the last Sonic state, and validators holding two thirds of the weight sign that state with ECDSA. A quantum attacker who derives their keys can sign a false state and claim it all.

## Evidence

- [The validators registry](https://etherscan.io/address/0x72965045a6691e5a74299d1e878f303264d4d910#code) recovers each signature on a new state with ECDSA and needs weight above 533 of 800. The deposit holds 1.3 billion WFTM and 1,301 WETH.
- [The deposit](https://etherscan.io/address/0xade2ef0101278fe11490f2ee2aad7915a094ade9#code) pays any claim whose proof fits the last recorded state.
- Three owners of the team's [Safe](https://etherscan.io/address/0x9fe65a5418850015a9d8ad3ca50d6a0b9769fbe0) can upgrade the contract that checks the signatures.

## Reviewer notes

### Mechanism

claim and claimFor (TokenDeposit.sol 87-103) verify a Merkle proof against lastState() of the state oracle, which only the update manager 0xb0becf0f writes. Its update function passes the signature bundle to the validators registry (ValidatorsRegistry.sol 82: ECDSA.recover, then the stored weight). A relayer must send the update; its key is an ordinary account key, derived the same way. New validators are installed only through such an update. Rated MEDIUM (exposure rubric, step 3): a contract upgrade by the Safe.

### Checks

- eth_getCode at block 26,700,000: 163 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xade2ef0101278fe11490f2ee2aad7915a094ade9
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0x9fe65a5418850015a9d8ad3ca50d6a0b9769fbe0
- the verified source of 0xade2ef0101278fe11490f2ee2aad7915a094ade9 can upgrade: _authorizeUpgrade in TokenDeposit does not always revert
- Sourcify for 0xa1e2481a9cd0cb0447eeb1cbc26f1b3fff3bec20: verified, name ERC1967Proxy
- Sourcify for 0xade2ef0101278fe11490f2ee2aad7915a094ade9: verified, name TokenDeposit
- value at block 26,700,000: 0.00 ETH + 8 priced tokens = $2,756,658
- Ruled out: the 200-day fail-safe as a protection: it opens exits, it doesn't check a state.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Not in `value.usd`, at DefiLlama's prices of block 26,738,500, which no check re-runs: WFTM $33.0M. So large a holding may not sell at that price.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader at block 26,700,000; MEDIUM kept (exposure rubric, step 3: the Safe upgrades the update manager).
- 2026-12-31: its largest holdings named (#209).

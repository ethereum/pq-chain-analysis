---
id: mainwormholebridge-edaa0716-signer-key
format: 2
title: "Bridge fallback pays on a validator's forgeable signature once one is set"
status: confirmed
severity: MEDIUM
justification: "One forged key would release pool funds; the proxy admin's owner can upgrade the contract."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xedaa0716711545d866cc3193568d4fa7d4e90608"
  name: "MainWormholeBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xedaa0716711545d866cc3193568d4fa7d4e90608#code
  proxy_of: "0x72667e8ccb72ccce352f51eed0e8bcf037ef280f"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x41bdd852d3618dc5d6338279f373bf7935dc0242"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the contract to check a post-quantum signature before setting a validator."
evidence_level: source
checks:
- id: "fn-sig"
  source: "0x72667e8ccb72ccce352f51eed0e8bcf037ef280f"
  file: "MainWormholeBridge.sol"
  line: 3487
  has: "function completeTransferIfBridgeFails("
  says: "header of the signed function"
  for: [what, notes]
- id: "fn-body"
  source: "0x72667e8ccb72ccce352f51eed0e8bcf037ef280f"
  file: "MainWormholeBridge.sol"
  lines: [3487, 3501]
  has: "MainPool(pool).unstake(to, tokenType, lockedFrom, lockedUntil, mainIndex, tokenAmountOrID);"
  says: "the function requires isSignedByValidator then calls unstake on the pool"
  for: [what, notes]
- id: "isbv"
  source: "0x72667e8ccb72ccce352f51eed0e8bcf037ef280f"
  file: "MainWormholeBridge.sol"
  line: 3377
  has: "return validator != address(0) && validator == _hash.recover(_signature);"
  says: "the recovered address is compared with the stored validator"
  for: [evidence-1, what, justification, action, notes]
- id: "setter"
  source: "0x72667e8ccb72ccce352f51eed0e8bcf037ef280f"
  file: "MainWormholeBridge.sol"
  line: 3335
  has: "function setValidator(address validator_) external onlyOwner {"
  says: "setValidator carries the onlyOwner modifier"
  for: [what, notes]
- id: "validator"
  call: "0xedaa0716711545d866cc3193568d4fa7d4e90608"
  fn: "validator()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the stored validator reads zero"
  for: [what, notes]
- id: "owner"
  call: "0xedaa0716711545d866cc3193568d4fa7d4e90608"
  fn: "owner()(address)"
  is: "0x41bdd852d3618dc5d6338279f373bf7935dc0242"
  says: "the owner at the block"
  for: [what, notes]
- id: "guard"
  call: "0xedaa0716711545d866cc3193568d4fa7d4e90608"
  from: "0x0000000000000000000000000000000000000001"
  reverts_with: "Ownable: caller is not the owner"
  says: "a non-owner caller is refused"
  data: "0x1327d3d800000000000000000000000041bdd852d3618dc5d6338279f373bf7935dc0242"
  for: [what, notes]
- id: "ok"
  call: "0xedaa0716711545d866cc3193568d4fa7d4e90608"
  from: "0x41bdd852d3618dc5d6338279f373bf7935dc0242"
  reverts: false
  says: "the same call from the owner does not revert"
  data: "0x1327d3d800000000000000000000000041bdd852d3618dc5d6338279f373bf7935dc0242"
  for: [what, notes]
- id: "req"
  source: "0x72667e8ccb72ccce352f51eed0e8bcf037ef280f"
  file: "MainWormholeBridge.sol"
  line: 3497
  has: "isSignedByValidator(encodeForSignature(to, tokenType, lockedFrom, lockedUntil, mainIndex, tokenAmountOrID), signature),"
  says: "the require line calls isSignedByValidator"
  for: [what, notes]
- id: "isbv-sig"
  source: "0x72667e8ccb72ccce352f51eed0e8bcf037ef280f"
  file: "MainWormholeBridge.sol"
  line: 3376
  has: "function isSignedByValidator(bytes32 _hash, bytes memory _signature) public view returns (bool) {"
  says: "header of isSignedByValidator"
  for: [what, notes]
- id: "set-validator"
  call: "0xedaa0716711545d866cc3193568d4fa7d4e90608"
  data: "0x1327d3d80000000000000000000000000000000000000000000000000000000000000001"
  from: "0x41bdd852d3618dc5d6338279f373bf7935dc0242"
  is: "0x"
  says: "the owner can store a validator"
  for: [evidence-2, what, notes]
- id: "set-validator-other"
  call: "0xedaa0716711545d866cc3193568d4fa7d4e90608"
  data: "0x1327d3d80000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot"
  for: [evidence-2, what, notes]
- id: "do-upgrade"
  call: "0xedaa0716711545d866cc3193568d4fa7d4e90608"
  data: "0x3659cfe600000000000000000000000072667e8ccb72ccce352f51eed0e8bcf037ef280f"
  from: "0x41bdd852d3618dc5d6338279f373bf7935dc0242"
  is: "0x"
  says: "an upgrade passes when 0x41bd…0242 calls it"
  for: [justification, action, notes]
- id: "do-upgrade-other"
  call: "0xedaa0716711545d866cc3193568d4fa7d4e90608"
  data: "0x3659cfe600000000000000000000000072667e8ccb72ccce352f51eed0e8bcf037ef280f"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes]
- id: "name"
  source: "0x72667e8ccb72ccce352f51eed0e8bcf037ef280f"
  file: "MainWormholeBridge.sol"
  line: 3437
  has: "contract MainWormholeBridge is WormholeBridge {"
  says: "the contract declaration"
  for: [name, notes]
- id: "impl-slot"
  storage: "0xedaa0716711545d866cc3193568d4fa7d4e90608"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000072667e8ccb72ccce352f51eed0e8bcf037ef280f"
  says: "the EIP-1967 implementation slot holds the implementation address"
  for: [proxy_of, notes]
- id: "pool"
  call: "0xedaa0716711545d866cc3193568d4fa7d4e90608"
  fn: "pool()(address)"
  is: "0x5c67fa0c6add1edb64bf43cc63c5441f7c5cfe02"
  says: "the pool the bridge unstakes from"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: bridge fallback pays on a validator's forgeable signature once one is set."
  claims: "c69fd0ec456f8abdc8dc10053eee56845dae9f61557465b53f363ae849d2f1c1"
related:
- mainwormholebridge-edaa0716-rotate-signer-before-migrating
---

## What happens

If its message bridge fails, this contract completes a transfer on an ECDSA signature of one stored validator. None is stored at this block, so the path is shut; the owner can store one. A quantum attacker who then derives that key can sign transfers to itself.

## Evidence

- [The implementation](https://etherscan.io/address/0x72667e8ccb72ccce352f51eed0e8bcf037ef280f#code) compares the recovered address with the stored validator.
- The [owner](https://etherscan.io/address/0x41bdd852d3618dc5d6338279f373bf7935dc0242) can store a validator, which opens this path.

## Reviewer notes

### Mechanism

completeTransferIfBridgeFails requires isSignedByValidator, which compares the recovered address with validator (3377), and calls unstake on the pool. validator() is zero, which that line treats as not set. setValidator (3335) is the owner's, and the owner's call to it passes at the block. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 680 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x72667e8ccb72ccce352f51eed0e8bcf037ef280f
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0x41bdd852d3618dc5d6338279f373bf7935dc0242
- Sourcify for 0xedaa0716711545d866cc3193568d4fa7d4e90608: verified, name ERC1967Proxy
- Sourcify for 0x72667e8ccb72ccce352f51eed0e8bcf037ef280f: verified, name MainWormholeBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- the pool 0x5c67 holds no ETH and no priced token at the block; the signed path is shut because validator() reads zero and the owner can set it
- Ruled out: forged signatures passing today: no validator is stored.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; pool read and signed-path state recorded.

---
id: hungryhamsterclub-dec995f7-rotate-signer-before-migrating
format: 2
title: Hungry Hamster Club's mint signer must rotate before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signature mints stop if the signer's account takes real code, and the admin role can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdec995f7bd1c165441375e318ae41f3b014b14d0'
  name: HungryHamsterClub
  code: verified
  code_url: https://etherscan.io/address/0xdec995f7bd1c165441375e318ae41f3b014b14d0#code
  copies: 2
  family: 4ed29960cdd80ab3e994a8f668239e91
  upgradeable: 'no'
  admin: '0x3680fd6cfdec94d2fca9fac09e3a62b5c2b970d1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 56
impact: liveness
action: Replace the stored signer with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: entry
  source: '0xdec995f7bd1c165441375e318ae41f3b014b14d0'
  file: contracts/HHC.sol
  lines:
  - 64
  - 73
  has: function privateMint(uint64 amount, uint64 maxAmount, bytes memory signature) external canMint(amount) whenNotPaused
    nonReentrant
  says: privateMint is the public mint and takes a signature
  for:
  - evidence-1
  - what
- id: signer-var
  source: '0xdec995f7bd1c165441375e318ae41f3b014b14d0'
  file: contracts/HHC.sol
  line: 32
  has: address public signer;
  says: the trusted key is one address kept in storage
  for:
  - what
- id: recover
  source: '0xdec995f7bd1c165441375e318ae41f3b014b14d0'
  file: '@sigpub/signatures-verify/Signature.sol'
  line: 15
  has: return ecrecover(messageHash, v, r, s);
  says: the signature is recovered with the built-in ecrecover
  for:
  - evidence-1
  - what
- id: compare
  source: '0xdec995f7bd1c165441375e318ae41f3b014b14d0'
  file: contracts/HHC.sol
  line: 68
  has: if(Signature.verify(maxAmount, msg.sender, signature) != signer) revert InvalidSignature();
  says: a recovery that is not the stored signer reverts the mint
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: no-1271
  selector: '0xdec995f7bd1c165441375e318ae41f3b014b14d0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code holds no ERC-1271 check that could ask a signer with real code
  for:
  - what
- id: no-1271-legacy
  selector: '0xdec995f7bd1c165441375e318ae41f3b014b14d0'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code holds no legacy ERC-1271 check either
  for:
  - notes
- id: spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns no address for a signer whose account has real code; a delegation still recovers
  for:
  - justification
  - what
- id: signer
  call: '0xdec995f7bd1c165441375e318ae41f3b014b14d0'
  fn: signer()(address)
  is: '0xadbdaa15099bfd69e6aaf904b4fdc4d305dadae1'
  says: the stored signer at the block
  for:
  - evidence-2
  - evidence-3
  - what
- id: signer-code
  code: '0xadbdaa15099bfd69e6aaf904b4fdc4d305dadae1'
  is: empty
  bytes: 0
  says: the signer's account has no code at the block
  for:
  - evidence-2
- id: signer-nonce
  nonce: '0xadbdaa15099bfd69e6aaf904b4fdc4d305dadae1'
  is: 0
  says: the signer's account has never sent a transaction
  for:
  - notes
- id: supply
  call: '0xdec995f7bd1c165441375e318ae41f3b014b14d0'
  fn: totalSupply()(uint256)
  is: 5555
  says: 5,555 tokens are minted at the block
  for:
  - what
- id: max-supply
  call: '0xdec995f7bd1c165441375e318ae41f3b014b14d0'
  fn: MAX_SUPPLY()(uint256)
  is: 5555
  says: the supply cap is 5,555
  for:
  - what
- id: mint-now
  call: '0xdec995f7bd1c165441375e318ae41f3b014b14d0'
  data: '0xecd1436c000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000004168d3e8bab57bfe669b66fb7fa6e46c13306a674ce3ae5fe9ed8948124a7446353b72c109fd07b917d2786d615c818b70036363217284a795eb094f3a39ad83801b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xf2618855bff2d8e7f5acf82438b36a012865a7fe'
  reverts_with: '0xfb88d215'
  says: the mint that passed in 2022 now reverts at the supply cap
  for:
  - what
- id: rotate
  source: '0xdec995f7bd1c165441375e318ae41f3b014b14d0'
  file: contracts/HHC.sol
  lines:
  - 89
  - 91
  has: function setSigner(address value) external onlyRole(DEFAULT_ADMIN_ROLE)
  says: the admin role can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
- id: raise-cap
  source: '0xdec995f7bd1c165441375e318ae41f3b014b14d0'
  file: contracts/HHC.sol
  lines:
  - 93
  - 95
  has: function setMaxSupply(uint _maxSupply) external onlyRole(DEFAULT_ADMIN_ROLE)
  says: the admin role can raise the supply cap
  for:
  - what
- id: phase-set
  source: '0xdec995f7bd1c165441375e318ae41f3b014b14d0'
  file: contracts/HHC.sol
  lines:
  - 106
  - 111
  has: function setPhase(Phases _phase) external onlyRole(DEFAULT_ADMIN_ROLE)
  says: the admin role can open the private phase
  for:
  - notes
- id: pause-set
  source: '0xdec995f7bd1c165441375e318ae41f3b014b14d0'
  file: contracts/HHC.sol
  lines:
  - 98
  - 104
  has: function setPause(bool pause) external onlyRole(DEFAULT_ADMIN_ROLE)
  says: the admin role can pause and unpause the mint
  for:
  - notes
- id: admin-role
  call: '0xdec995f7bd1c165441375e318ae41f3b014b14d0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x34ce61bd95d6c9da056c7a58944fb9a0ff932a7e'
  is: true
  says: the deployer holds the admin role at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-code
  code: '0x34ce61bd95d6c9da056c7a58944fb9a0ff932a7e'
  is: empty
  bytes: 0
  says: the admin role holder is an account with no code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-nonce
  nonce: '0x34ce61bd95d6c9da056c7a58944fb9a0ff932a7e'
  says: the admin role holder has sent 53 transactions, so its key still acts
  is: 53
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-no-role
  call: '0xdec995f7bd1c165441375e318ae41f3b014b14d0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x3680fd6cfdec94d2fca9fac09e3a62b5c2b970d1'
  is: false
  says: the owner holds no admin role and cannot reconfigure
  for:
  - notes
- id: paused
  call: '0xdec995f7bd1c165441375e318ae41f3b014b14d0'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: phase
  call: '0xdec995f7bd1c165441375e318ae41f3b014b14d0'
  fn: phase()(uint8)
  is: 1
  says: the phase is the private one
  for:
  - notes
- id: tx-mint
  tx: '0x40d6132b2a547371e0a237a72597e0bb05505db5abece636fb99762b48474408'
  to: '0xdec995f7bd1c165441375e318ae41f3b014b14d0'
  ok: true
  says: a real mint to this address succeeded in block 16,126,181
  for:
  - evidence-3
- id: recover-real
  call: '0x0000000000000000000000000000000000000001'
  data: '0x57a62bab6edc696c2f0f69660cabe89e9b11e04dbfcd2bef825346d4d1890a6e000000000000000000000000000000000000000000000000000000000000001b68d3e8bab57bfe669b66fb7fa6e46c13306a674ce3ae5fe9ed8948124a7446353b72c109fd07b917d2786d615c818b70036363217284a795eb094f3a39ad8380'
  is: '0x000000000000000000000000adbdaa15099bfd69e6aaf904b4fdc4d305dadae1'
  says: the signature of that mint recovers to the stored signer
  for:
  - evidence-3
- id: no-proxy
  storage: '0xdec995f7bd1c165441375e318ae41f3b014b14d0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the implementation slot is empty, so this address is not a proxy
  for:
  - upgradeable
- id: no-upgrade
  selector: '0xdec995f7bd1c165441375e318ae41f3b014b14d0'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dec995f7, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: HungryHamsterClub: a PQ-17 migration notice, kept. privateMint compares the ecrecover''d signer with
    the stored signer 0xADbd…DAe1 (no code, nonce 0), and setSigner, setMaxSupply, setPhase and setPause are open
    to DEFAULT_ADMIN_ROLE, held by the live deployer EOA 0x34ce…2a7e (nonce 53); the owner() the tool records as
    admin holds no role. The mint is dormant at the 5,555 cap, not closed, since the admin can raise the cap and
    reopen a phase. A real 2022 mint (tx 0x40d6…4408) passed with a signature that recovers to that signer. No ERC-1271,
    no proxy, no fixed gas, no replay in the dossier. INFORMATIONAL, PQ-17, liveness. The refuter agreed with no
    objection.'
- who: "reader-70"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: privateMint recovers with ecrecover and requires the stored signer (compare), the signer has no code and nonce 0, setSigner and the cap/phase setters are open to DEFAULT_ADMIN_ROLE held by the live deployer EOA, a real 2022 mint recovered to that signer, the mint is dormant at 5,555 but can be reopened, and there is no ERC-1271 path, proxy or fixed gas. The loss is only for the signer's own account moving to real code, and the admin can rotate the key first, which is the PQ-17 notice."
  claims: "5a90f2f53ed7b6d6395de49f173c98df3e921136645d2f7fdf6ad99a5886e978"
related: []
---

## What happens

The club mints a token against a signature from one stored signer key, checked with ECDSA. If that account takes real code its signatures stop recovering and every signature mint fails; an EIP-7702 delegation still recovers. All 5,555 tokens are minted, so mints revert; the admin can raise the cap.

## Evidence

- The [verified source](https://etherscan.io/address/0xdec995f7bd1c165441375e318ae41f3b014b14d0#code) recovers the mint signature with ecrecover and requires the result to equal the stored signer.
- The stored signer [0xADbd…DAe1](https://etherscan.io/address/0xadbdaa15099bfd69e6aaf904b4fdc4d305dadae1) has no code, and the admin role can replace it with setSigner.
- In [this mint](https://etherscan.io/tx/0x40d6132b2a547371e0a237a72597e0bb05505db5abece636fb99762b48474408) the check passed: its signature recovers to that stored signer.

## Reviewer notes

### Mechanism

privateMint (contracts/HHC.sol 64-73) takes amount, maxAmount and a signature; canMint (34-40) requires amount <= maxPerTx, supply + amount <= MAX_SUPPLY and msg.sender == tx.origin, the function requires phase PRIVATE and the pause off, and line 68 reverts InvalidSignature unless Signature.verify(maxAmount, msg.sender, signature) equals the stored signer (line 32). Signature.verify (Signature.sol 5-16) hashes abi.encode(target, amount), prefixes the signed-message string and returns ecrecover(messageHash, v, r, s) at line 15; it never asks the signer through ERC-1271. setSigner (89-91) writes the stored key, and setMaxSupply (93-95), setPhase (106-111) and setPause (98-104) are gated by DEFAULT_ADMIN_ROLE. State at block 26,438,999: signer 0xADbd…DAe1 has no code and nonce 0; phase is PRIVATE; paused is false; totalSupply 5,555 equals MAX_SUPPLY, so privateMint reverts ExceededMaxSupply (0xfb88d215) for any amount of one or more. DEFAULT_ADMIN_ROLE is held by 0x34ce…2a7e, an EOA with nonce 53; the owner 0x3680…70d1 holds no role. A real mint in block 16,126,181 passed this check, and its signature recovers to that stored signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: line 68 compares the recovered address with the stored one, and neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a gas amount fixed around the recovery: Signature.sol line 15 calls the built-in ecrecover, which forwards all gas; nothing fails at activation with nobody migrating.
- Ruled out: a closed path: the phase is private and the contract is not paused, and setMaxSupply or setPhase can reopen it, so the mint is dormant.
- Ruled out: a dead admin key: 0x34ce…2a7e has no code, has sent 53 transactions, and hasRole(DEFAULT_ADMIN_ROLE) is true.
- Ruled out: a signer that already has code: 0xADbd…DAe1 has none and nonce 0 at the block.
- Ruled out: a replay: the dossier lists none for this address; the cited transaction is a real mint that succeeded, and its signature recovers to the stored signer.
- Ruled out: another public mint without a signature: airdrop is gated by DEFAULT_ADMIN_ROLE.
- Ruled out: a lockout from the msg.sender == tx.origin gate (line 38): the review does not file that gate on its own.
- Ruled out: the other copy: 2 addresses run this code; the reads here are this address's own, and this address is in use (56 calls in the 90 days to the block).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

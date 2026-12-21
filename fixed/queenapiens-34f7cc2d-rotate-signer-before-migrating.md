---
id: queenapiens-34f7cc2d-rotate-signer-before-migrating
format: 2
title: NFT mint signer must be replaced before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x34f7cc2d9affd01876043674e83f6e6f6d773234'
  name: QueenApiens
  code: verified
  code_url: https://etherscan.io/address/0x34f7cc2d9affd01876043674e83f6e6f6d773234#code
  copies: 1
  admin: '0x01fdce143227494860f50974be940ef47f3754cf'
value:
  usd: 18
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signing key with setSigningAddress before the current signer's account moves to real code.
evidence_level: source
checks:
- id: name
  call: '0x34f7cc2d9affd01876043674e83f6e6f6d773234'
  fn: name()(string)
  is: TestDeploy
  says: the token's on-chain name is TestDeploy
  for:
  - what
- id: ecdsa
  source: '0x34f7cc2d9affd01876043674e83f6e6f6d773234'
  file: contracts/EIP712Allowlisting.sol
  lines:
  - 54
  - 55
  has: require(recovery == sigKey, "invalid signature");
  says: the allowlist mint recovers the signature with ECDSA and requires the stored signing key
  for:
  - evidence-1
  - justification
  - what
- id: allow-mod
  source: '0x34f7cc2d9affd01876043674e83f6e6f6d773234'
  file: contracts/QueenApiens.sol
  line: 167
  has: external payable requiresAllowSig(signature,msg.sender)
  says: allowlistMint runs the signature check for the caller
  for:
  - evidence-1
- id: signer
  call: '0x34f7cc2d9affd01876043674e83f6e6f6d773234'
  fn: getSigningAddress()(address)
  is: '0x44b19A4915c215AAdd494CedE6d06D6e5813c3D2'
  says: the stored signing key is set
  for:
  - what
- id: signer-code
  code: '0x44b19a4915c215aadd494cede6d06d6e5813c3d2'
  is: empty
  says: the signer has no code today, so its signatures recover now
  for:
  - what
- id: setter
  source: '0x34f7cc2d9affd01876043674e83f6e6f6d773234'
  file: contracts/EIP712Listable.sol
  lines:
  - 37
  - 38
  has: function setSigningAddress(address _sigKey) public onlyOwner {
  says: the owner replaces the signing key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x34f7cc2d9affd01876043674e83f6e6f6d773234'
  fn: owner()(address)
  is: '0x01fDCE143227494860F50974bE940ef47F3754cf'
  says: the owner who can replace the key and move the phase
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x01fdce143227494860f50974be940ef47f3754cf'
  is: 43
  says: the owner is an account that has sent 43 transactions
  for:
  - evidence-2
  - justification
- id: phase
  storage: '0x34f7cc2d9affd01876043674e83f6e6f6d773234'
  slot: '0x25'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: the active phase (slot 37, between the phase list at 36 and the max supply 8,888 at 38) is 2, the last signed
    phase
  for:
  - what
- id: phase-setter
  source: '0x34f7cc2d9affd01876043674e83f6e6f6d773234'
  file: contracts/Phaseable.sol
  line: 43
  has: function previousPhase() public onlyOwner {
  says: the owner can move the active phase back
  for:
  - what
- id: maxsupply
  storage: '0x34f7cc2d9affd01876043674e83f6e6f6d773234'
  slot: '0x26'
  is: '0x00000000000000000000000000000000000000000000000000000000000022b8'
  says: slot 38 holds the max supply 8,888, placing the active phase at slot 37
  for:
  - what
- id: supply
  call: '0x34f7cc2d9affd01876043674e83f6e6f6d773234'
  fn: totalSupply()(uint256)
  is: 12
  says: 12 tokens exist, far below the phase caps
  for:
  - notes
- id: withdraw
  source: '0x34f7cc2d9affd01876043674e83f6e6f6d773234'
  file: contracts/QueenApiens.sol
  lines:
  - 209
  - 210
  has: TREASURY.transfer(address(this).balance);
  says: the ETH held is mint proceeds the owner sends to the treasury
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x34f7cc2d9affd01876043674e83f6e6f6d773234'
  is: 10000000000000000
  says: the contract holds 0.01 ETH
  for:
  - whose
- id: airdrop
  source: '0x34f7cc2d9affd01876043674e83f6e6f6d773234'
  file: contracts/Phaseable.sol
  line: 28
  has: function airdrop(address recipient, uint256 quantity, bool enumerate) public onlyOwner
  says: the owner can mint to any recipient without a signature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-34f7cc2d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: QueenApiens test deployment: three signed mints need the stored key''s ECDSA signature; the live
    owner can replace it and change the phase. PQ-17 migration notice, INFORMATIONAL from LOW. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: three signed mints compare with the stored signing key; setSigningAddress and phase setter owner-only; slot 37 activePhase 2"
  claims: "f5885bb9f72873a9d530075a3be368f3ec6366f29998833fed4e58241bfc9287"
related: []
---

## What happens

This NFT (TestDeploy on chain) lets users mint only with an ECDSA signature from one stored key; the owner can mint directly. The owner opened all phases and can close them. If the signer's account takes real code, signed mints fail until the owner sets a new key; EIP-7702 delegations still work.

## Evidence

- The [verified source](https://etherscan.io/address/0x34f7cc2d9affd01876043674e83f6e6f6d773234#code) requires the recovered address to equal the stored signing key on each signed mint.
- Only the [owner](https://etherscan.io/address/0x01fdce143227494860f50974be940ef47f3754cf) can replace the key, with setSigningAddress.

## Reviewer notes

### Mechanism

allowlistMint, bagAllowMint and freeClaimMint run modifiers (EIP712Allowlisting.sol, lines 45-131) that build an EIP-712 digest, recover it with OpenZeppelin ECDSA and require the result to equal sigKey and the caller to be the named recipient. sigKey is set only by setSigningAddress (EIP712Listable.sol, lines 37-38, onlyOwner). At the block sigKey is 0x44b1...c3d2, an address with no code and nonce 0; the owner 0x01fd...54cf is an EOA with nonce 43. The phase struct sits at slots 36-38: 6 phases, active phase 2, max supply 8,888; canMint allows any phase not above the active one, so all three signed mints are open; nextPhase and previousPhase (onlyOwner) move it. 12 tokens are minted, far under the caps. Mint payments stay in the contract until the owner sends them to the treasury with withdrawFunds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the modifiers compare the ECDSA result only (lines 54-55, 106-107, 128-129).
- Ruled out: a closed path: the active phase is 2 (slot 37), the signer is set, and 12 of 8,888 tokens are minted.
- Ruled out: a key-only direct call by the signer: the signer is not the owner; the owner alone can mint without a signature through airdrop (Phaseable.sol line 28), which is not the signer's path.
- Ruled out: a gas limit fixed in code: the recovery goes through OpenZeppelin ECDSA with all gas; no replay is listed for this code.
- Ruled out: copies: the dossier lists no other address running this code.
- Ruled out: project: the source names only an author handle and a bare URL, so no project is stated.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

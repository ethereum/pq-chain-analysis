---
id: morpherbridge-005cb9ad-signed-shortcut-lost
format: 2
title: Morpher bridge users whose accounts take real code lose signed claims
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the operator's side earns the fee, so it calls the wallet first."
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x005cb9ad7c713bff25ed07f3d9e1c3945e543cd5'
  name: MorpherBridge
  project: morpher
  code: verified
  code_url: https://etherscan.io/address/0x2ff56722b83752c9309fcc0c78af7cb619da986b#code
  proxy_of: '0x2ff56722b83752c9309fcc0c78af7cb619da986b'
  copies: 1
  upgradeable: 'yes'
  admin: '0x78920530cc8c7057a2db850d6f45cef5bf3867d9'
value:
  usd: 32
  basis: held
activity: {}
impact: liveness
action: Tell users to claim before their accounts take real code; afterwards only the direct claim is left, and
  it waits for a real root.
evidence_level: source
checks:
- id: signed
  source: '0x2ff56722b83752c9309fcc0c78af7cb619da986b'
  file: /contracts/MorpherBridge.sol
  line: 471
  has: toEthSignedMessageHash().recover(_userConfirmationSignature) == _usrAddr
  says: the MPH claim sent for a user passes only when the signature recovers to that user's address
  for:
  - evidence-1
  - justification
  - what
- id: signed-eth
  source: '0x2ff56722b83752c9309fcc0c78af7cb619da986b'
  file: /contracts/MorpherBridge.sol
  line: 409
  has: toEthSignedMessageHash().recover(_userConfirmationSignature) == _usrAddr
  says: the claim that converts to ETH for a user makes the same comparison
  for:
  - notes
- id: gate
  source: '0x2ff56722b83752c9309fcc0c78af7cb619da986b'
  file: /contracts/MorpherBridge.sol
  line: 469
  has: public onlyRole(SIDECHAINOPERATOR_ROLE) returns(uint)
  says: only an account with the operator role can send the signed claim
  for:
  - evidence-2
  - what
  - justification

- id: gate-role
  source: '0x2ff56722b83752c9309fcc0c78af7cb619da986b'
  file: /contracts/MorpherBridge.sol
  lines:
  - 161
  - 164
  has: hasRole(role, _msgSender())
  says: the role is checked on the sender of the call
  for:
  - evidence-2
  - what
- id: own-root
  source: '0x2ff56722b83752c9309fcc0c78af7cb619da986b'
  file: /contracts/MorpherBridge.sol
  line: 472
  has: updateSideChainMerkleRoot(_rootHash);
  says: the signed claim stores the root the operator passes before the proof is checked
  for:
  - notes
- id: payout
  source: '0x2ff56722b83752c9309fcc0c78af7cb619da986b'
  file: /contracts/MorpherBridge.sol
  lines:
  - 485
  - 498
  has: transfer( _finalOutput, convertTokens);
  says: the signed claim mints the user's tokens and sends them, less a fee, to the address the user signed
  for:
  - what
  - justification

- id: burned
  source: '0x2ff56722b83752c9309fcc0c78af7cb619da986b'
  file: /contracts/MorpherBridge.sol
  lines:
  - 334
  - 336
  has: Performs a merkle proof on the number of token that have been burned by the user on the side chain.
  says: claims pay tokens the user burned on the linked chain
  for:
  - what
- id: direct
  source: '0x2ff56722b83752c9309fcc0c78af7cb619da986b'
  file: /contracts/MorpherBridge.sol
  lines:
  - 338
  - 349
  has: _chainTransfer(_msgSender(), _tokenClaimed, _numOfToken);
  says: claimStagedTokens mints the claimed tokens to its caller on a proof, with no signature argument
  for:
  - action
  - evidence-3
  - justification
  - what
- id: root-setter
  source: '0x2ff56722b83752c9309fcc0c78af7cb619da986b'
  file: /contracts/MorpherBridge.sol
  lines:
  - 183
  - 187
  has: withdrawalData.merkleRoot = _rootHash;
  says: the operator role can store a new root at any time
  for:
  - action
- id: team
  source: '0x2ff56722b83752c9309fcc0c78af7cb619da986b'
  file: /contracts/MorpherState.sol
  lines:
  - 9
  - 9
  has: Morpher platform
  says: the verified source names the Morpher platform
  for:
  - project
- id: operators
  call: '0xd6bfa0868a901be396b9a294de78441b240a45b8'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xc08f7188394b31596c538860a69934f466a85ebc66fc5d1d967ccfaef4a6bdab'
  is: 2
  says: two accounts hold the operator role
  for:
  - evidence-2
- id: operator
  call: '0xd6bfa0868a901be396b9a294de78441b240a45b8'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xc08f7188394b31596c538860a69934f466a85ebc66fc5d1d967ccfaef4a6bdab'
  - '0xccccc0405e2ea54ca901f929965227c50235d87b'
  is: true
  says: 0xCCCc...D87b holds the operator role
  for:
  - evidence-2
- id: access
  call: '0x88a610554eb712dcd91a47108ae59028b3de6614'
  fn: morpherAccessControlAddress()(address)
  is: '0xd6bfa0868a901be396b9a294de78441b240a45b8'
  says: this is the role registry the bridge asks
  for:
  - notes
- id: state-slot
  storage: '0x005cb9ad7c713bff25ed07f3d9e1c3945e543cd5'
  slot: '0x33'
  is: '0x88a610554eb712dcd91a47108ae59028b3de6614'
  says: the bridge reads its addresses from this state contract
  for:
  - notes
- id: in-use
  call: '0x88a610554eb712dcd91a47108ae59028b3de6614'
  fn: morpherBridgeAddress()(address)
  is: '0x005cb9ad7c713bff25ed07f3d9e1c3945e543cd5'
  says: the platform's state contract names this address as its bridge
  for:
  - notes
- id: minter
  call: '0xd6bfa0868a901be396b9a294de78441b240a45b8'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x005cb9ad7c713bff25ed07f3d9e1c3945e543cd5'
  is: true
  says: the bridge may mint through the platform's token contract
  for:
  - notes
- id: signed-runs
  call: '0x005cb9ad7c713bff25ed07f3d9e1c3945e543cd5'
  data: '0xf526dc2b0000000000000000000000007c294addb5854246672c72bdb39db6af4da75aab00000000000000000000000000000000000000000000003635c9adc5dea000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ccccc0405e2ea54ca901f929965227c50235d87b00000000000000000000000000000000000000000000003635c9adc5dea00000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000c0ffee015c199b124260d0e0799d9988be97ec91a106bbf6e0a656d7185ebcf9b45b4ac4000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ea2400997c120d985f88b30f96f1be74bfb7550460e07ddf7f0645d780745a4b43ce92b611dde0894ca6cf865b225f3eea953604bf56d80789e8494dda923bed1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xccccc0405e2ea54ca901f929965227c50235d87b'
  is: '0x00000000000000000000000000000000000000000000003635c9adc5dea00000'
  says: sent by the operator with a test user's valid signature, the signed MPH claim passes at the block and returns
    the amount paid
  for:
  - evidence-1
  - what
- id: wrong-signer
  call: '0x005cb9ad7c713bff25ed07f3d9e1c3945e543cd5'
  data: '0xf526dc2b0000000000000000000000007c294addb5854246672c72bdb39db6af4da75aab00000000000000000000000000000000000000000000003635c9adc5dea000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ccccc0405e2ea54ca901f929965227c50235d87b00000000000000000000000000000000000000000000003635c9adc5dea00000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000c0ffee015c199b124260d0e0799d9988be97ec91a106bbf6e0a656d7185ebcf9b45b4ac40000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000419ff6580aec3e06fe185d897a9f2844c8ba9438a05032e1fd32dfbc84fd7848561243aa9e9c0bbe47ecbc63e87cf2f8b9b5889be635d2ecd37acadc6a833531641c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xccccc0405e2ea54ca901f929965227c50235d87b'
  reverts_with: Users signature does not validate
  says: the same call reverts when the signature does not recover to the user
  for:
  - evidence-1
  - what
- id: user-refused
  call: '0x005cb9ad7c713bff25ed07f3d9e1c3945e543cd5'
  data: '0xf526dc2b0000000000000000000000007c294addb5854246672c72bdb39db6af4da75aab00000000000000000000000000000000000000000000003635c9adc5dea000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ccccc0405e2ea54ca901f929965227c50235d87b00000000000000000000000000000000000000000000003635c9adc5dea00000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000c0ffee015c199b124260d0e0799d9988be97ec91a106bbf6e0a656d7185ebcf9b45b4ac4000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ea2400997c120d985f88b30f96f1be74bfb7550460e07ddf7f0645d780745a4b43ce92b611dde0894ca6cf865b225f3eea953604bf56d80789e8494dda923bed1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7c294addb5854246672c72bdb39db6af4da75aab'
  reverts_with: Permission denied
  says: the same call sent by the user itself is refused
  for:
  - evidence-2
  - what
- id: eth-stopped
  call: '0x005cb9ad7c713bff25ed07f3d9e1c3945e543cd5'
  data: '0x9291b7e20000000000000000000000007c294addb5854246672c72bdb39db6af4da75aab00000000000000000000000000000000000000000000003635c9adc5dea000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ccccc0405e2ea54ca901f929965227c50235d87b00000000000000000000000000000000000000000000003635c9adc5dea00000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000c0ffee015c199b124260d0e0799d9988be97ec91a106bbf6e0a656d7185ebcf9b45b4ac4000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ea2400997c120d985f88b30f96f1be74bfb7550460e07ddf7f0645d780745a4b43ce92b611dde0894ca6cf865b225f3eea953604bf56d80789e8494dda923bed1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xccccc0405e2ea54ca901f929965227c50235d87b'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000025341000000000000000000000000000000000000000000000000000000000000'
  says: the claim that converts to ETH reverts at the block at the router approval, after the signature passed
  for:
  - notes
- id: placeholder
  call: '0x005cb9ad7c713bff25ed07f3d9e1c3945e543cd5'
  fn: withdrawalData()(bytes32,uint256)
  is:
  - '0x1111122222223333333111111222222233333331111111122222222333333333'
  - 1748350607
  says: the stored root is a patterned placeholder, written on 27 May 2025
  for:
  - action
  - evidence-3
  - what
- id: direct-waits
  call: '0x005cb9ad7c713bff25ed07f3d9e1c3945e543cd5'
  fn: claimStagedTokens(uint256,uint256,bytes32[])()
  args:
  - 1000000000000000000000
  - 1000000000000000000000
  - []
  from: '0x7c294addb5854246672c72bdb39db6af4da75aab'
  reverts_with: Merkle Proof failed
  says: a test user's direct claim fails its proof against the stored root
  for:
  - action
  - evidence-3
  - what
- id: direct-real-root
  call: '0x005cb9ad7c713bff25ed07f3d9e1c3945e543cd5'
  fn: claimStagedTokens(uint256,uint256,bytes32[])()
  args:
  - 1000000000000000000000
  - 1000000000000000000000
  - []
  from: '0x7c294addb5854246672c72bdb39db6af4da75aab'
  override:
    '0x005cb9ad7c713bff25ed07f3d9e1c3945e543cd5':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000041': '0x5c199b124260d0e0799d9988be97ec91a106bbf6e0a656d7185ebcf9b45b4ac4'
  is: []
  says: with a root that lists the test user, the same direct claim passes without a signature
  for:
  - action
  - justification
  - what
- id: idle
  nonce: '0xccccc0405e2ea54ca901f929965227c50235d87b'
  at: 22580000
  is: 877
  says: the operator's transaction count on 28 May 2025
  for:
  - notes
- id: idle-now
  nonce: '0xccccc0405e2ea54ca901f929965227c50235d87b'
  is: 877
  says: the operator's transaction count is unchanged at the block
  for:
  - notes
- id: mph-held
  call: '0x6369c3dadfc00054a42ba8b2c09c48131dd4aa38'
  fn: balanceOf(address)(uint256)
  args:
  - '0x005cb9ad7c713bff25ed07f3d9e1c3945e543cd5'
  is: 0
  says: the bridge holds no MPH at the block
  for:
  - notes
- id: fee-recipient
  source: '0x2ff56722b83752c9309fcc0c78af7cb619da986b'
  file: /contracts/MorpherBridge.sol
  line: 491
  has: MorpherToken(state.morpherTokenAddress()).transfer(feeRecipient, fee);
  says: the operator passes fee and feeRecipient and the claim sends the fee there
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-005cb9ad, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: ''users'' is not shown. The $32 is 0.01769459 ETH from one plain transfer in block 15056702
    that the contract credits to nobody, while the cited checks concern minted MPH, of which the bridge holds none.
    Leave whose empty and put the question who owns this ETH under Questions (the card then stays a candidate),
    or back an owner with a check of the funding. (the card was edited after this answer)'
- who: reader-204, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Morpher''s bridge: the user signs a claim for MPH burned on another chain, and only the operator
    role can send the call that recovers the signature. A user whose account takes real code loses it; the direct
    claim needs no signature but waits for a real root. PQ-19, INFORMATIONAL, liveness, unfixed: no-vouch (15:00
    interim); the census said third-party. The refuter objected that whose was not shown for the 0.0177 ETH; the
    reader emptied it and kept the question, so the card is a candidate, and reworded the action.'
- who: "reader-204"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Morpher's bridge: the user signs a claim for MPH burned on another chain, and only the operator role can send the call that recovers the signature. A u"
  claims: "6075f5e84f0f47c8de5e75a9046f12e25892e2eca069e1be61a0ed234c506039"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the operator sends the claim and passes fee and feeRecipient, so it can call the signer's wallet first and the wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the operator's side earns the fee, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "52c68bf7ab038f151f363f818d3e39dee9e3e207e28e5ebfea70c5340b6fb128"

related: []
---

## What happens

Morpher's bridge pays users tokens they burned on another chain. The operator can send a claim the user signed. The operator earns the fee and can call the signer's wallet first. Claiming directly needs no signature but now waits for a real root.

## Evidence

- [claimStagedTokensAndSendForUser](https://etherscan.io/address/0x2ff56722b83752c9309fcc0c78af7cb619da986b#code) requires the signature to recover to the named user. It still runs for the operator.
- [onlyRole](https://etherscan.io/address/0x2ff56722b83752c9309fcc0c78af7cb619da986b#code) lets operator accounts alone send the signed claim; the user's own call is refused.
- [claimStagedTokens](https://etherscan.io/address/0x2ff56722b83752c9309fcc0c78af7cb619da986b#code) pays its caller on a proof, with no signature. The stored root is a placeholder.

## Reviewer notes

### Mechanism

claimStagedTokensAndSendForUser (MorpherBridge.sol 469-502) and claimStagedTokensConvertAndSendForUser (407-461) require SIDECHAINOPERATOR_ROLE on the sender, recover an eth-signed hash of (amount, output address, chain id) with OpenZeppelin ECDSA and compare it with _usrAddr. They store the root the operator passes, check the user's leaf against it, count the claim, mint MPH through the platform's token contract, pay a fee and send the rest as MPH or, in the second function, as ETH. There is no ERC-1271 path. Under EIP-8151 the recovery is empty once the user's account has real code, so both revert. Direct path: claimStagedTokens (338-350) mints to msg.sender on the same kind of leaf, with no signature. It needs a root that lists the user, which the operator role stores with updateSideChainMerkleRoot (183-187). At the block the root is a placeholder, so a direct claim waits for the operator, while the signed claim brings its own root and passes in a simulated call. The operator sends the call and its side earns the fee it passes to feeRecipient (the operator passes fee and feeRecipient (check fee-recipient)); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a retired copy: the platform's state contract names this address as its bridge and it holds the minter role. It is idle: the stored root dates from 27 May 2025, every signed claim would rewrite that date, and the operator account that has sent transactions has sent none since 28 May 2025.
- Ruled out: a closed signed path: a simulated operator call with a test user's signature passes for MPH. The variant that pays ETH reverts at the block at the router approval, whoever signed.
- Ruled out: an ERC-1271 or code-size branch: lines 409 and 471 only recover with ECDSA.
- Ruled out: a signature another party relied on (PQ-15): the signature releases the signer's own tokens, and it is checked in the call that uses it.
- Ruled out: a trusted key (PQ-17): the recovered address is compared with the user named in the call; the operator is checked as sender, not by signature.
- Ruled out: a fixed gas amount: OpenZeppelin's recover forwards all gas.
- Ruled out: whose money: the bridge holds no MPH, claims are minted to users. It holds about 0.018 ETH whose origin was not established; users describes the claims it handles.

### Questions

- Whose is the 0.0177 ETH ($32) the bridge holds? It came in one plain transfer from an exchange's wallet in July 2022, and the contract credits it to nobody.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.

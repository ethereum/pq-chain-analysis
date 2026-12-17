---
id: launchpad-65f94a24-rotate-signer-before-migrating
format: 2
title: Launchpad has no campaign; rotate a validator added before real code
status: confirmed
severity: INFORMATIONAL
justification: No campaign is registered yet; a validator the owner adds can be replaced before its account takes
  real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x65f94a24d07229c7969eccb684ede43d0be681fc'
  name: Launchpad
  code: verified
  code_url: https://etherscan.io/address/0x65f94a24d07229c7969eccb684ede43d0be681fc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x126ca27f259e65e442a0da93a113bee09220fb0f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a validator with addCampaign and replace it with updateCampaign before its account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x65f94a24d07229c7969eccb684ede43d0be681fc'
  file: Launchpad.sol
  line: 51
  has: require(ECDSA.recover(proof, signature) == campaign.validator, "whitelist verification failed");
  says: mintWhitelisted recovers the signature with ECDSA and requires it to equal the campaign's stored validator
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x65f94a24d07229c7969eccb684ede43d0be681fc'
  file: ECDSA.sol
  line: 173
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: zero
  source: '0x65f94a24d07229c7969eccb684ede43d0be681fc'
  file: ECDSA.sol
  lines:
  - 174
  - 176
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery is treated as an invalid signature
  for:
  - what
- id: throw
  source: '0x65f94a24d07229c7969eccb684ede43d0be681fc'
  file: ECDSA.sol
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid signature makes the recovery revert
  for:
  - what
- id: no-1271
  bytecode: '0x65f94a24d07229c7969eccb684ede43d0be681fc'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x65f94a24d07229c7969eccb684ede43d0be681fc'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - what
- id: update-onlyowner
  source: '0x65f94a24d07229c7969eccb684ede43d0be681fc'
  file: Launchpad.sol
  lines:
  - 187
  - 198
  has: address validator_ ) external onlyOwner
  says: updateCampaign takes a validator address and only the owner can call it
  for:
  - action
  - evidence-3
  - justification
  - what
- id: update-stores
  source: '0x65f94a24d07229c7969eccb684ede43d0be681fc'
  file: Launchpad.sol
  line: 221
  has: validator_, campaign.minted
  says: updateCampaign stores the supplied validator in the campaign
  for:
  - action
  - evidence-3
  - what
- id: add-onlyowner
  source: '0x65f94a24d07229c7969eccb684ede43d0be681fc'
  file: Launchpad.sol
  lines:
  - 144
  - 155
  has: address validator_ ) external onlyOwner
  says: addCampaign takes a validator address and only the owner can call it
  for:
  - action
  - evidence-3
  - justification
  - what
- id: add-stores
  source: '0x65f94a24d07229c7969eccb684ede43d0be681fc'
  file: Launchpad.sol
  line: 179
  has: validator_, 0);
  says: addCampaign stores the validator for a new campaign
  for:
  - action
  - evidence-3
  - what
- id: campaign-guard
  source: '0x65f94a24d07229c7969eccb684ede43d0be681fc'
  file: Launchpad.sol
  line: 46
  has: require(campaign.contractAddress != address(0), "contract not register");
  says: mintWhitelisted requires a campaign registered for the NFT contract in a private mapping keyed by that address
  for:
  - what
- id: window-guard
  source: '0x65f94a24d07229c7969eccb684ede43d0be681fc'
  file: Launchpad.sol
  lines:
  - 55
  - 56
  has: require(block.timestamp < campaign.expirationTime, "activity ended");
  says: a whitelisted mint also needs the campaign's listing window open
  for:
  - what
- id: update-needs-campaign
  source: '0x65f94a24d07229c7969eccb684ede43d0be681fc'
  file: Launchpad.sol
  line: 213
  has: require(campaign.contractAddress != address(0), "contract address not exist");
  says: updateCampaign reverts unless the campaign already exists
  for:
  - notes
- id: validator-nonzero
  source: '0x65f94a24d07229c7969eccb684ede43d0be681fc'
  file: Launchpad.sol
  line: 210
  has: require(validator_ != address(0), "validator can't be empty");
  says: a whitelisted campaign's validator must be nonzero
  for:
  - notes
- id: owner
  call: '0x65f94a24d07229c7969eccb684ede43d0be681fc'
  fn: owner()(address)
  is: '0x126ca27f259e65e442a0da93a113bee09220fb0f'
  says: the owner at the block is 0x126ca27f259e65e442a0da93a113bee09220fb0f
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-code
  code: '0x126ca27f259e65e442a0da93a113bee09220fb0f'
  is: empty
  says: the owner has no code, so an ECDSA key controls it
  for:
  - evidence-3
  - justification
  - what
- id: owner-nonce
  nonce: '0x126ca27f259e65e442a0da93a113bee09220fb0f'
  is: 65
  says: the owner has sent 65 transactions, so it is a live account
  for:
  - action
  - evidence-3
  - justification
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x65f94a24d07229c7969eccb684ede43d0be681fc'
  is: 0
  says: the launchpad holds no ETH at the block
  for:
  - notes
- id: not-proxy
  storage: '0x65f94a24d07229c7969eccb684ede43d0be681fc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: code-size
  code: '0x65f94a24d07229c7969eccb684ede43d0be681fc'
  is: contract
  bytes: 22721
  says: the address runs its own 22,721-byte contract code
  for:
  - notes
- id: mint-normal
  source: '0x65f94a24d07229c7969eccb684ede43d0be681fc'
  file: Launchpad.sol
  line: 82
  has: Campaign memory campaign = _campaignsNormal[contractAddress];
  says: the unsigned mint reads the separate normal-campaign mapping, not the whitelisted one
  for:
  - notes
- id: sig-param
  source: '0x65f94a24d07229c7969eccb684ede43d0be681fc'
  file: Launchpad.sol
  line: 40
  has: bytes memory signature
  says: the whitelist signature is an argument of the mintWhitelisted call itself
  for:
  - what
- id: deploy
  code: '0x65f94a24d07229c7969eccb684ede43d0be681fc'
  at: 14454807
  is: contract
  says: the contract's code exists at block 14,454,807
  for:
  - evidence-2
  - what
- id: deploy-before
  code: '0x65f94a24d07229c7969eccb684ede43d0be681fc'
  at: 14454806
  is: empty
  says: no code at block 14,454,806, so 14,454,807 is its creation block
  for:
  - evidence-2
  - what
- id: no-campaign
  logs: '0x65f94a24d07229c7969eccb684ede43d0be681fc'
  topic: '0x1ebad72acc6feda7e05c36b675743d5adbf66d79db870fa67e5943ee8a15585d'
  from: 14454807
  count: 0
  says: no AddCampaign event was emitted from deployment to the block, so no campaign is registered
  for:
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-65f94a24, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the card does not state the path''s state at the block; mintWhitelisted also needs a
    whitelisted campaign registered for the NFT (Launchpad.sol line 46) inside its window (lines 55-56), no campaign
    is shown, and whether one exists cannot be read (private mapping keyed by unknown addresses; agent log scans
    capped at 2,000 blocks; deployed at block 14,454,807), so the card should say the path is live, dormant or open.;
    action: ''Replace each campaign''s validator'' presumes a registered whitel (the card was edited after this
    answer)'
- who: reader-145, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Launchpad 0x65f94a24: mintWhitelisted recovers an ECDSA signature against a whitelisted campaign''s
    stored validator; addCampaign and updateCampaign are onlyOwner and store the validator, and the owner 0x126ca27f259e65e442a0da93a113bee09220fb0f
    is a live EOA (nonce 65). Refuter objection resolved: read the AddCampaign logs from deployment at block 14,454,807
    to the block in 10,000-block windows and none was emitted, so no campaign is registered and no validator is
    set at the block; the card now states this, adds the no-campaign and deployment checks, and conditions the action
    on a campaign the owner adds. INFORMATIONAL PQ-17 migration notice.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWhitelisted recovers ECDSA to campaign.validator (Launchpad.sol:51); no AddCampaign logs since deploy, owner EOA can add/update validator."
  claims: "7b2f4e275e7cb9fe737fdff9cb6e8070d9edd3aa90464594d602fcec43169dab"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWhitelisted recovers ECDSA to campaign.validator (Launchpad.sol:51); no AddCampaign logs since deploy, owner EOA can add/update validator."
  claims: "7b2f4e275e7cb9fe737fdff9cb6e8070d9edd3aa90464594d602fcec43169dab"
related: []
---

## What happens

mintWhitelisted needs an ECDSA signature recovering to a campaign's validator. No campaign has been added since deployment; the owner can add one and replace its validator with updateCampaign. If that validator's account takes real code its signatures fail; an EIP-7702 delegation still works.

## Evidence

- [mintWhitelisted](https://etherscan.io/address/0x65f94a24d07229c7969eccb684ede43d0be681fc#code) recovers the signature with ECDSA and requires it to equal the campaign's stored validator.
- [No AddCampaign event](https://etherscan.io/address/0x65f94a24d07229c7969eccb684ede43d0be681fc#events) was emitted from deployment at block 14,454,807 to the block, so no campaign is registered.
- The owner can add a campaign and replace its validator with [addCampaign and updateCampaign](https://etherscan.io/address/0x65f94a24d07229c7969eccb684ede43d0be681fc#code).

## Reviewer notes

### Mechanism

mintWhitelisted (lines 37-74) reads _campaignsWhitelisted[contractAddress] (line 45), requires campaign.contractAddress != 0 (line 46), recovers ECDSA.recover(proof, signature) over keccak256(abi.encodePacked(block.chainid, address(this), contractAddress, msg.sender)) (line 51) and requires it to equal campaign.validator; it also requires the listing window (lines 55-56). addCampaign (onlyOwner, lines 144-185) stores a campaign with its validator (line 179); updateCampaign (onlyOwner, lines 187-228) replaces the validator of an existing campaign (line 221) and reverts if none exists (line 213). No AddCampaign event was emitted from the contract's deployment at block 14,454,807 to block 26,438,999, so no campaign is registered and mintWhitelisted reverts "contract not register"; the owner can add one. Neither path asks ERC-1271 (no 0x1626ba7e or 0x20c13b0b in the runtime code), so under EIP-8151 a validator account with real code stops recovering while an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a validator with real code: the only recovery is ECDSA.recover (line 51), and the runtime code holds neither ERC-1271 selector.
- Ruled out: A fixed gas amount: ECDSA.recover calls the precompile with all remaining gas; the code sets no gas limit.
- Ruled out: A signature rechecked after another party acted on it: mintWhitelisted checks the signature in the call that mints.
- Ruled out: A path closed for good: the owner is a live EOA (nonce 65) and addCampaign and updateCampaign are onlyOwner; no campaign exists at the block, so the owner can add one.
- Ruled out: A key set at the block: no AddCampaign event was emitted from deployment to the block, so no campaign and no validator are registered.
- Ruled out: A direct path for the same act: mint reads the separate normal-campaign mapping (line 82) and mints a normal campaign without a validator, not a whitelisted campaign.
- Ruled out: An implementation used only by proxies: this is a standalone contract with no proxy slots and the dossier lists no copies.
- Ruled out: Funds at stake: the contract holds 0 ETH and no priced tokens.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

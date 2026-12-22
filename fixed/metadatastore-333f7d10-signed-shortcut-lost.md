---
id: metadatastore-333f7d10-signed-shortcut-lost
format: 2
title: Users whose accounts take real code lose the signed profile update
status: confirmed
severity: INFORMATIONAL
justification: A user loses only the signed way, and only by moving its account to real code; the direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x333f7d10c3d8f3b0a070c0f6673cf61bd4a86622'
  name: MetadataStore
  code: verified
  code_url: https://etherscan.io/address/0x137a2417edb173e43ccc246dc76dfeb5281005cc#code
  proxy_of: '0x137a2417edb173e43ccc246dc76dfeb5281005cc'
  copies: 1
  upgradeable: 'yes'
  admin: '0x35f7c96c392cd70ca5dbaedb2005a946a82e8a95'
value:
  usd: 361
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell users that the signed profile update stops once their account takes real code; the direct call keeps
  working.
evidence_level: source
checks:
- id: signed-fn
  selector: '0x137a2417edb173e43ccc246dc76dfeb5281005cc'
  fn: addOrUpdateUser(bytes,string,string,string,uint256)
  says: the code has the signed profile update
  for:
  - what
- id: direct-fn
  selector: '0x137a2417edb173e43ccc246dc76dfeb5281005cc'
  fn: addOrUpdateUser(string,string,string)
  says: the code has the direct profile update
  for:
  - action
  - evidence-2
  - what
- id: recover
  source: '0x137a2417edb173e43ccc246dc76dfeb5281005cc'
  file: MetadataStore.sol
  line: 623
  has: return ecrecover(_signHash, v, r, s);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: signed-user
  source: '0x137a2417edb173e43ccc246dc76dfeb5281005cc'
  file: MetadataStore.sol
  lines:
  - 1035
  - 1040
  has: _addOrUpdateUser(_user, _contactData, _location, _username);
  says: the signed update writes the profile of the recovered address after checking its nonce
  for:
  - evidence-1
  - justification
  - what
- id: direct-body
  source: '0x137a2417edb173e43ccc246dc76dfeb5281005cc'
  file: MetadataStore.sol
  line: 1057
  has: _addOrUpdateUser(msg.sender, _contactData, _location, _username);
  says: the direct update writes the caller's own profile
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x137a2417edb173e43ccc246dc76dfeb5281005cc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x137a2417edb173e43ccc246dc76dfeb5281005cc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: offers
  call: '0x333f7d10c3d8f3b0a070c0f6673cf61bd4a86622'
  fn: offersSize()(uint256)
  is: '8'
  says: 'eight offers are registered at this address: it is in use'
  for:
  - what
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x333f7d10c3d8f3b0a070c0f6673cf61bd4a86622'
  is: '200000000000000000'
  says: the address holds 0.2 ETH
  for:
  - whose
- id: stake-eth
  source: '0x137a2417edb173e43ccc246dc76dfeb5281005cc'
  file: MetadataStore.sol
  line: 751
  has: require(msg.value == stakeAmount, "ETH amount is required");
  says: sellers pay an ETH stake into the contract when they add an offer
  for:
  - whose
- id: stake-token
  source: '0x137a2417edb173e43ccc246dc76dfeb5281005cc'
  file: MetadataStore.sol
  line: 765
  has: stakes[_itemId].owner = _owner;
  says: each stake is recorded as the seller's
  for:
  - whose
- id: update-code
  source: '0x137a2417edb173e43ccc246dc76dfeb5281005cc'
  file: MetadataStore.sol
  lines:
  - 924
  - 926
  has: function updateCode(address newCode) public onlyOwner {
  says: the owner can replace the code behind the proxy
  for:
  - admin
  - upgradeable
- id: owner
  call: '0x333f7d10c3d8f3b0a070c0f6673cf61bd4a86622'
  fn: owner()(address)
  is: '0x35f7C96C392cD70ca5DBaeDB2005a946A82e8a95'
  says: the proxy's owner is set at the block
  for:
  - admin
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-333f7d10, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MetadataStore signed profile update has a direct-call twin for the caller''s own profile: INFORMATIONAL
    under PQ-19 (was LOW). Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed addOrUpdateUser (MetadataStore.sol:1028-1043) writes the ecrecover'd signer's profile (line 623); the direct overload (line 1057) writes msg.sender's; no ERC-1271 path"
  claims: "d64d601276363ffae3041c0988cc701310890823721ea782e97c42605318cf15"
related: []
---

## What happens

This registry of trade offers lets a user set its profile with an ECDSA-signed message that anyone can submit, or by calling it directly. A user whose account takes real code can no longer use the signed way; an EIP-7702 delegation keeps working.

## Evidence

- [addOrUpdateUser](https://etherscan.io/address/0x137a2417edb173e43ccc246dc76dfeb5281005cc#code) with a signature recovers the signer with ECDSA and updates the profile of the address it recovers.
- [addOrUpdateUser](https://etherscan.io/address/0x137a2417edb173e43ccc246dc76dfeb5281005cc#code) without a signature updates the caller's own profile.

## Reviewer notes

### Mechanism

The proxy delegates every call to MetadataStore (EIP-1822 slot). addOrUpdateUser(bytes,string,string,string,uint256) (lines 1028-1043) hashes this address, username, contact data and nonce, prefixes it as an Ethereum signed message, recovers the signer with ecrecover (line 623), requires the nonce to equal user_nonce of the recovered address (line 1037), bumps it and writes the profile of the recovered address. Under EIP-8151 an account with real code recovers no address, so its signed update no longer reaches its profile. addOrUpdateUser(string,string,string) (lines 1052-1058) writes msg.sender's profile directly, and addOffer writes it too. The profile only holds contact data, location and username; no funds pass through the signed path. The 0.2 ETH held is offer stakes paid by sellers in addOffer (line 751/760) and returned by removeOffer or the allowed escrow. The owner can replace the code with updateCode (lines 924-926).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: neither isValidSignature selector is in the implementation's code, and the source has no code-size branch.
- Ruled out: a fixed gas amount: ecrecover is compiled by solc 0.5 and forwards the available gas; the proxy forwards gas minus 10,000.
- Ruled out: another signed function: _recoverAddress is reached only from _getSigner, used by addOrUpdateUser and the view getMessageSigner.
- Ruled out: an unused address: offersSize() is 8 and the address holds 0.2 ETH at the block.
- Ruled out: the escrow that may call addOrUpdateUser(address,...) as an allowed contract checks its own signatures; any effect there belongs to the escrow's own card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

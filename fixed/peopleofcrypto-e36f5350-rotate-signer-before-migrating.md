---
id: peopleofcrypto-e36f5350-rotate-signer-before-migrating
format: 2
title: People Of Crypto signing key must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Personalizing breaks only if the signing key's account takes real code; the owner can replace the
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe36f5350b097ea72e561ee154b45363c808a56d2'
  name: PeopleOfCrypto
  code: verified
  code_url: https://etherscan.io/address/0xbac39e7e0832143c6910b92f11bfbf45574ee0e5#code
  proxy_of: '0xbac39e7e0832143c6910b92f11bfbf45574ee0e5'
  copies: 1
  upgradeable: 'yes'
  admin: '0x46ac83d74091dd54b503d89fa92b5c788bcd3886'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signing key with setSignAddress before moving that key's account to real code.
evidence_level: source
checks:
- id: signer
  call: '0xe36f5350b097ea72e561ee154b45363c808a56d2'
  fn: signAddress()(address)
  is: '0x4e2422AC29B72290Be28C6a7c3Fad7A7fDA69e7a'
  says: the stored signing key is 0x4e24...9e7a
  for:
  - evidence-1
  - what
- id: personalize-compare
  source: '0xbac39e7e0832143c6910b92f11bfbf45574ee0e5'
  file: src/solc_0.8/raffle/PeopleOfCrypto.sol
  lines:
  - 229
  - 243
  has: ) == signAddress,
  says: personalize accepts a signature only if it recovers to signAddress
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xbac39e7e0832143c6910b92f11bfbf45574ee0e5'
  file: src/solc_0.8/raffle/PeopleOfCrypto.sol
  line: 174
  has: ECDSA.recover(
  says: checkPersonalizationSignature recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: recover-revert
  source: '0xbac39e7e0832143c6910b92f11bfbf45574ee0e5'
  file: '@openzeppelin/contracts-0.8/utils/cryptography/ECDSA.sol'
  lines:
  - 172
  - 179
  has: if (signer == address(0))
  says: a recovery that yields no address becomes an error, not an address
  for:
  - justification
  - what
- id: revert-reason
  source: '0xbac39e7e0832143c6910b92f11bfbf45574ee0e5'
  file: '@openzeppelin/contracts-0.8/utils/cryptography/ECDSA.sol'
  lines:
  - 23
  - 35
  has: 'revert("ECDSA: invalid signature");'
  says: that error reverts the call
  for:
  - what
- id: rotate
  source: '0xbac39e7e0832143c6910b92f11bfbf45574ee0e5'
  file: src/solc_0.8/raffle/PeopleOfCrypto.sol
  lines:
  - 267
  - 269
  has: function setSignAddress(address _signAddress) external onlyOwner {
  says: setSignAddress, onlyOwner, replaces the signing key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-owner
  source: '0xbac39e7e0832143c6910b92f11bfbf45574ee0e5'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  lines:
  - 48
  - 51
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: only the owner passes the onlyOwner gate
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xe36f5350b097ea72e561ee154b45363c808a56d2'
  fn: owner()(address)
  is: '0xdbbB4277913aedC39b0eCaf5eBE6135a57d7B06a'
  says: the owner who can call setSignAddress is 0xdbbB...B06a
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xdbbb4277913aedc39b0ecaf5ebe6135a57d7b06a'
  is: contract
  says: the owner is a contract, a Safe
  for:
  - evidence-2
- id: owner-safe
  call: '0xdbbb4277913aedc39b0ecaf5ebe6135a57d7b06a'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner Safe needs two of its owners to execute
  for:
  - action
  - evidence-2
- id: owner-owners
  call: '0xdbbb4277913aedc39b0ecaf5ebe6135a57d7b06a'
  fn: getOwners()(address[])
  is:
  - '0xF06dD9b61d480704Cc7bEF717e5Ea6efB6Af75bE'
  - '0xeB4f156291bb990884C4333c79010356759aceBD'
  - '0xe19ae8F9B36Ca43D12741288D0e311396140DF6F'
  says: the owner Safe has three owners, so two of three can call setSignAddress
  for:
  - evidence-2
- id: signer-eoa
  code: '0x4e2422ac29b72290be28c6a7c3fad7a7fda69e7a'
  is: empty
  says: the signing key's account has no code at the block, so its signatures recover today
  for:
  - what
- id: supply
  call: '0xe36f5350b097ea72e561ee154b45363c808a56d2'
  fn: totalSupply()(uint256)
  is: '8430'
  says: 8,430 tokens exist at the block
  for:
  - evidence-3
  - what
- id: max-supply
  call: '0xe36f5350b097ea72e561ee154b45363c808a56d2'
  fn: MAX_SUPPLY()(uint256)
  is: '8430'
  says: the collection's maximum is 8,430, so the whole supply is minted
  for:
  - evidence-3
  - what
- id: limit
  source: '0xbac39e7e0832143c6910b92f11bfbf45574ee0e5'
  file: src/solc_0.8/raffle/PeopleOfCrypto.sol
  lines:
  - 94
  - 98
  has: totalSupply() + _amount <= MAX_SUPPLY;
  says: mint refuses any amount that would pass the maximum supply
  for:
  - evidence-3
- id: no-1271
  selector: '0xbac39e7e0832143c6910b92f11bfbf45574ee0e5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation's code holds no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xbac39e7e0832143c6910b92f11bfbf45574ee0e5'
  has: 20c13b0b
  absent: true
  says: the implementation's code holds no legacy ERC-1271 selector
  for:
  - notes
- id: mint-check
  source: '0xbac39e7e0832143c6910b92f11bfbf45574ee0e5'
  file: src/solc_0.8/raffle/PeopleOfCrypto.sol
  lines:
  - 114
  - 117
  has: checkSignature(_wallet, _signatureId, address(this), block.chainid, _signature) == signAddress
  says: mint compares its own recovered signer with signAddress
  for:
  - notes
- id: personalize-write
  source: '0xbac39e7e0832143c6910b92f11bfbf45574ee0e5'
  file: src/solc_0.8/raffle/PeopleOfCrypto.sol
  line: 247
  has: personalizationTraits[_tokenId] = _personalizationMask;
  says: personalize is what writes a token's personalization
  for:
  - notes
- id: admin-owner
  call: '0x46ac83d74091dd54b503d89fa92b5c788bcd3886'
  fn: owner()(address)
  is: '0x6ec4090d0F3cB76d9f3D8c4D5BB058A225E560a1'
  says: the proxy admin's owner is the Safe 0x6ec4...60a1
  for:
  - notes
- id: owner-nonce
  call: '0xdbbb4277913aedc39b0ecaf5ebe6135a57d7b06a'
  fn: nonce()(uint256)
  is: '0'
  says: the owner Safe has not executed a transaction yet
  for:
  - notes
- id: owner-key-1
  nonce: '0xeb4f156291bb990884c4333c79010356759acebd'
  min: 1
  says: one owner of the Safe has sent transactions, so its key is live
  for:
  - notes
- id: owner-key-2
  nonce: '0xe19ae8f9b36ca43d12741288d0e311396140df6f'
  min: 1
  says: a second owner has sent transactions, so two of three keys are live
  for:
  - notes
- id: proxy-impl
  storage: '0xe36f5350b097ea72e561ee154b45363c808a56d2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000bac39e7e0832143c6910b92f11bfbf45574ee0e5'
  says: the proxy delegates to the verified PeopleOfCrypto implementation 0xbac39e7e
  for:
  - notes
- id: proxy-admin
  storage: '0xe36f5350b097ea72e561ee154b45363c808a56d2'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000046ac83d74091dd54b503d89fa92b5c788bcd3886'
  says: the proxy admin is the ProxyAdmin 0x46ac83d7, not the owner
  for:
  - notes
- id: proxy-delegates
  source: '0xe36f5350b097ea72e561ee154b45363c808a56d2'
  file: solc_0.7/openzeppelin/proxy/TransparentUpgradeableProxy.sol
  line: 150
  has: 'require(msg.sender != _admin(), "TransparentUpgradeableProxy: admin cannot fallback to proxy target");'
  says: only the proxy admin's calls are kept from the implementation, so the owner's call is delegated
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e36f5350, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: People Of Crypto''s proxy 0xe36f5350 runs the verified PeopleOfCrypto code behind 0xbac39e7e:
    personalize recovers the holder''s signature with ECDSA and requires it to equal signAddress (0x4e2422ac, an
    empty account), which setSignAddress (onlyOwner) replaces; all 8,430 tokens are minted, so personalize is the
    key''s live use and mint cannot succeed. Re-rated LOW to INFORMATIONAL (migration notice, PQ-17). The owner
    is the 2-of-3 Safe 0xdbbb (threshold 2, two live owner keys), and there is no ERC-1271 path. This card is the
    proxy alone; the never-initialized implementation 0x4971bfce is named in the notes and not judged here. Refuter
    agreed; no corrections. Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Personalize requires an ECDSA signature recovering to the stored signAddress, which setSignAddress replaces for the owner Safe; all 8,430 tokens are minted so personalize is the key's live use, and no ERC-1271 path exists."
  claims: "7d5f8995dd3e11f296b50c2e5cffbf8ad1078421929f69a5f28ffb89682fdf61"
related: []
---

## What happens

All 8,430 tokens are minted; a holder personalizes a token with a signature from the contract's stored signing key. Under EIP-8151 that key's signatures stop recovering once its account has real code, so personalizing fails until the owner replaces it; an EIP-7702 delegation still works.

## Evidence

- [personalize](https://etherscan.io/address/0xbac39e7e0832143c6910b92f11bfbf45574ee0e5#code) accepts a token holder's personalization only if the signature recovers to the stored signing key.
- [setSignAddress](https://etherscan.io/address/0xbac39e7e0832143c6910b92f11bfbf45574ee0e5#code) lets the owner, a 2-of-3 Safe, replace that key.
- [totalSupply](https://etherscan.io/address/0xe36f5350b097ea72e561ee154b45363c808a56d2#readContract) reads 8,430, the whole supply, so the sale cannot mint more.

## Reviewer notes

### Mechanism

personalize (PeopleOfCrypto.sol, lines 223-249) requires the caller to own the token, then requires checkPersonalizationSignature(msg.sender, id, address(this), chainid, tokenId, mask, signature) to equal signAddress (lines 232-243). checkPersonalizationSignature (lines 164-192) builds an eth-signed hash and returns ECDSA.recover (line 174); ECDSA.recover rejects a recovery that yields no address (ECDSA.sol lines 172-179) and reverts (lines 23-35), and any other result differs from signAddress. signAddress (line 40) is set in initialize (line 55) and replaced by setSignAddress (lines 267-269, onlyOwner; the owner is the Safe 0xdbbB...). mint (lines 104-143) compares checkSignature(...) with signAddress too (lines 114-117), but totalSupply is 8,430 of MAX_SUPPLY 8,430 (lines 16, 94-98), so mint cannot succeed and personalizing is the key's live use. Under EIP-8151 ecrecover returns nothing for an account with real code, so this key's signatures stop matching until the owner replaces it. The state is the proxy's: 0xe36f5350 delegates to 0xbac39e7e, never initialized itself.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with real code: personalize and mint compare only the ECDSA-recovered address, and the implementation's runtime code holds no isValidSignature selector, final or legacy.
- Ruled out: A direct path for the same act: personalize has no alternative without the key's signature, and nothing else writes personalizationTraits (line 247 is its only write).
- Ruled out: A closed path: the sale is complete, but personalize is not behind paused or the wave; any token holder still needs the key's signature for it.
- Ruled out: A fixed gas amount: the recovery is Solidity's ecrecover builtin inside OpenZeppelin ECDSA.recover, which forwards all gas; nothing fixes 3,000 gas.
- Ruled out: A proxy that intercepts the owner's call: the owner 0xdbbB is not the proxy admin 0x46ac83d7, so its setSignAddress call is delegated to the implementation rather than kept by the proxy.
- Ruled out: A break with nobody migrating: nothing in the code changes on activation day for a signer without code, and the dossier lists no replays or recoveries for this address.
- Ruled out: A dead owner: the owner Safe has not executed a transaction yet (nonce 0), but it is a 2-of-3 Safe and two of its three owner accounts have sent transactions, so it can call setSignAddress.
- Ruled out: The implementation 0x4971bfce that runs the same code is never initialized; this card is about the proxy 0xe36f5350, which holds the owner, the signing key and the minted supply.
- Ruled out: An upgrade: the proxy admin 0x46ac83d7 (its owner the Safe 0x6ec4...) can replace the implementation, another way to replace the key; setSignAddress alone is enough.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.

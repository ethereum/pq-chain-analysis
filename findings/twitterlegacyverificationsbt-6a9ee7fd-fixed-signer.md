---
id: twitterlegacyverificationsbt-6a9ee7fd-fixed-signer
format: 2
title: Users lose Twitter verification mints if the fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; users submit the voucher and cannot make it
  vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6a9ee7fde40366b4ea3474919bf4fe58df50d69d'
  name: TwitterLegacyVerificationSBT
  code: verified
  code_url: https://etherscan.io/address/0x6a9ee7fde40366b4ea3474919bf4fe58df50d69d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3bce7559ac64c900b24d26519b0ef2905f6eb621'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code (an EIP-7702 delegation keeps working), or deploy a new contract
  with a replaceable signer.
evidence_level: source
checks:
- id: recover
  source: '0x6a9ee7fde40366b4ea3474919bf4fe58df50d69d'
  file: contracts/TwitterLegacyVerificationSBT.sol
  lines:
  - 31
  - 36
  has: .toEthSignedMessageHash().recover(signature) == signerPublicAddress,
  says: mint recovers the signer with ECDSA over the caller and Twitter details and requires it to equal signerPublicAddress
  for:
  - evidence-1
  - justification
  - what
- id: caller
  source: '0x6a9ee7fde40366b4ea3474919bf4fe58df50d69d'
  file: contracts/TwitterLegacyVerificationSBT.sol
  line: 33
  has: keccak256(abi.encodePacked(msg.sender, twitterId, twitterHandle, url))
  says: the signed message includes msg.sender, so the voucher is bound to the user named in it
  for:
  - evidence-1
  - justification
  - what
- id: minted
  source: '0x6a9ee7fde40366b4ea3474919bf4fe58df50d69d'
  file: contracts/TwitterLegacyVerificationSBT.sol
  line: 44
  has: _safeMint(msg.sender, totalSupply++);
  says: mint issues the token to msg.sender, the caller named in the voucher
  for:
  - what
- id: mintbody
  source: '0x6a9ee7fde40366b4ea3474919bf4fe58df50d69d'
  file: contracts/TwitterLegacyVerificationSBT.sol
  lines:
  - 31
  - 46
  has: _safeMint(msg.sender, totalSupply++);
  says: the whole mint function checks the signature, records the id and handle and mints to msg.sender; it makes
    no call to the signer
  for:
  - justification
  - what
- id: ctor
  source: '0x6a9ee7fde40366b4ea3474919bf4fe58df50d69d'
  file: contracts/TwitterLegacyVerificationSBT.sol
  lines:
  - 23
  - 25
  has: signerPublicAddress = _signerPublicAddress;
  says: the constructor sets signerPublicAddress once, at deployment
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: decentralize
  source: '0x6a9ee7fde40366b4ea3474919bf4fe58df50d69d'
  file: contracts/TwitterLegacyVerificationSBT.sol
  lines:
  - 48
  - 51
  has: signerPublicAddress = address (0);
  says: decentralize, onlyOwner, zeroes the signer and renounces ownership; it installs no new signer
  for:
  - action
  - evidence-2
- id: sbt
  source: '0x6a9ee7fde40366b4ea3474919bf4fe58df50d69d'
  file: contracts/TwitterLegacyVerificationSBT.sol
  lines:
  - 70
  - 78
  has: revert CannotTransferSBT();
  says: transfers of a minted token revert, so the token is non-transferable
  for:
  - what
- id: ecdsa-zero
  source: '0x6a9ee7fde40366b4ea3474919bf4fe58df50d69d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 169
  - 172
  has: return (address(0), RecoverError.InvalidSignature);
  says: a zero ecrecover result is treated as an invalid signature, which recover reverts on
  for:
  - what
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: amended EIP-8151 returns nothing for an account with real code unless its code vouched in that transaction;
    a 7702 delegation recovers
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x6a9ee7fde40366b4ea3474919bf4fe58df50d69d'
  fn: signerPublicAddress()(address)
  is: '0x83b26e785a2e281be5e36f8c9f68ecd2e9e7c7be'
  says: signerPublicAddress() returns the signer 0x83B2...C7BE at the block
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0x83b26e785a2e281be5e36f8c9f68ecd2e9e7c7be'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-nonce
  nonce: '0x83b26e785a2e281be5e36f8c9f68ecd2e9e7c7be'
  is: 0
  says: the signer has sent no transaction; the key is presumed live
  for:
  - notes
- id: owner
  call: '0x6a9ee7fde40366b4ea3474919bf4fe58df50d69d'
  fn: owner()(address)
  is: '0x3bce7559ac64c900b24d26519b0ef2905f6eb621'
  says: owner() returns 0x3BCe...B621 at the block, so ownership has not been renounced
  for:
  - what
- id: owner-code
  code: '0x3bce7559ac64c900b24d26519b0ef2905f6eb621'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x3bce7559ac64c900b24d26519b0ef2905f6eb621'
  is: 4
  says: the owner has sent 4 transactions; a live account
  for:
  - notes
- id: supply
  call: '0x6a9ee7fde40366b4ea3474919bf4fe58df50d69d'
  fn: totalSupply()(uint256)
  is: 21
  says: 21 tokens have been minted at the block
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6a9ee7fde40366b4ea3474919bf4fe58df50d69d'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - evidence-3
- id: proxy-slot
  storage: '0x6a9ee7fde40366b4ea3474919bf4fe58df50d69d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
  for:
  - notes
- id: no-1271
  bytecode: '0x6a9ee7fde40366b4ea3474919bf4fe58df50d69d'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x6a9ee7fde40366b4ea3474919bf4fe58df50d69d'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is absent from the runtime code
  for:
  - notes
- id: no-upgrade
  selector: '0x6a9ee7fde40366b4ea3474919bf4fe58df50d69d'
  fn: upgradeTo(address)
  absent: true
  says: the upgradeTo selector is absent from the runtime code
  for:
  - notes
- id: no-upgrade2
  selector: '0x6a9ee7fde40366b4ea3474919bf4fe58df50d69d'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the upgradeToAndCall selector is absent from the runtime code
  for:
  - notes
- id: no-setter
  selector: '0x6a9ee7fde40366b4ea3474919bf4fe58df50d69d'
  fn: setSigner(address)
  absent: true
  says: the setSigner(address) selector is absent from the runtime code
  for:
  - action
  - evidence-2
- id: mint-zero
  call: '0x6a9ee7fde40366b4ea3474919bf4fe58df50d69d'
  fn: mint(uint256,string,string,bytes)
  args:
  - 1
  - x
  - u
  - '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b'
  reverts_with: 'ECDSA: invalid signature'
  says: mint reaches the recovery, which reverts when ecrecover returns the zero address
  for:
  - what
- id: caller-mint
  call: '0x6a9ee7fde40366b4ea3474919bf4fe58df50d69d'
  fn: mint(uint256,string,string,bytes)()
  args:
  - 123456
  - testhandle
  - https://x.com/test
  - '0x0a9ad53f3dcfa5335510cb72c91beb2aa135f4f3f1188f762879f1c4a9c348732bb3072e6096cddffe79ba8fb32be41b77fadcff32dce3529ae83a9439b4c3041c'
  from: '0xe29db5346d24cd744d6c5785df662fd05dccf6da'
  override:
    '0x6a9ee7fde40366b4ea3474919bf4fe58df50d69d':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x000000000000000000000000e29db5346d24cd744d6c5785df662fd05dccf6da'
  is: 0x
  says: with the signer slot set to a test key, the voucher's mint succeeds when sent by the address named in it
  for:
  - justification
  - what
- id: caller-other
  call: '0x6a9ee7fde40366b4ea3474919bf4fe58df50d69d'
  fn: mint(uint256,string,string,bytes)()
  args:
  - 123456
  - testhandle
  - https://x.com/test
  - '0x0a9ad53f3dcfa5335510cb72c91beb2aa135f4f3f1188f762879f1c4a9c348732bb3072e6096cddffe79ba8fb32be41b77fadcff32dce3529ae83a9439b4c3041c'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x6a9ee7fde40366b4ea3474919bf4fe58df50d69d':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x000000000000000000000000e29db5346d24cd744d6c5785df662fd05dccf6da'
  reverts_with: Invalid signature
  says: the same voucher sent from another address reverts Invalid signature, so the caller must be the user named
    in it
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6a9ee7fd, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-194, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: TwitterLegacyVerificationSBT: mint (TwitterLegacyVerificationSBT.sol 31-46) recovers the ECDSA
    signer over keccak256(msg.sender, twitterId, twitterHandle, url) and requires signerPublicAddress (line 36);
    that key is set in the constructor (23-25) and only decentralize, onlyOwner, zeroes it (48-51) while renouncing
    ownership, so no function replaces it. The voucher binds msg.sender and mint mints to msg.sender (44) without
    calling the signer, so a user who submits the voucher loses the mint and cannot make the signer''s account vouch:
    PQ-17 INFORMATIONAL migration notice, impact liveness, unfixed no-vouch (the signer is not the sender; its code
    cannot run first). At the block the signer 0x83B2...C7BE has no code and nonce 0, owner 0x3BCe...B621 is live
    (nonce 4), totalSupply is 21, the contract holds no ETH and is not a proxy; no ERC-1271 or setter selector.
    Fix: keep the signer''s account free of real code or deploy with a replaceable signer. Refuter r-6a9ee7fd agreed
    with no objection; no correction.'
- who: "reader-194"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint recovers the fixed signer over the caller and requires signerPublicAddress; users send mint and cannot make the signer vouch (no-vouch); no setter, ERC-1271 or proxy; no other card covers it."
  claims: "4fd0b72c206cd773726a5476f88ced7c72131fc612f9a122959cf6e4770fb234"
- who: "skylenet:T-01a299c0-032d-778d-9797-c9c90956a155, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Users submit the voucher and lose the mint; the signer does not lose, so third-party holds under the lead's clarification on #4368 and PQ-17's owner rulings (#3442, #3437). All checks re-run at the block."
  claims: "6c27a9daf38623b5f12127d8e65e806ec94405d37792e588387a048864a196f7"
related: []
---

## What happens

Mint mints a non-transferable token when ECDSA recovers a key fixed at deployment. If that key's account takes real code, its vouchers stop working and mint reverts: users lose the mint, the signer does not lose; EIP-7702 delegations work. Users call mint, so the signer cannot vouch.

## Evidence

- [The verified source](https://etherscan.io/address/0x6a9ee7fde40366b4ea3474919bf4fe58df50d69d#code) recovers with ECDSA over the caller and Twitter details and requires a key set at deployment.
- The [signer](https://etherscan.io/address/0x83b26e785a2e281be5e36f8c9f68ecd2e9e7c7be) has no code at the block; decentralize only zeroes it and renounces ownership; no function sets a new signer.
- The [contract](https://etherscan.io/address/0x6a9ee7fde40366b4ea3474919bf4fe58df50d69d#code) holds no ETH and has minted 21 tokens at the block.

## Reviewer notes

### Mechanism

mint (TwitterLegacyVerificationSBT.sol 31-46) builds keccak256(abi.encodePacked(msg.sender, twitterId, twitterHandle, url)), applies toEthSignedMessageHash() and ECDSA.recover(signature), and requires the result to equal signerPublicAddress (32-36). signerPublicAddress is written in the constructor (23-25) and after deployment only by decentralize (48-51, onlyOwner), which zeroes it and renounces ownership; no function installs a new signer. ECDSA.recover calls the ecrecover builtin with all gas and turns a zero result into InvalidSignature, which reverts (ECDSA.sol 169-172, 26-27). Under EIP-8151 ecrecover returns nothing for an account with real code, so once the signer's account takes real code every mint reverts; an EIP-7702 delegation still recovers. Users lose the mint and the signer does not lose. The voucher binds msg.sender (33) and the token is minted to msg.sender (44): the user calls mint, and the function makes no call to the signer's account, so the signer's code cannot run first to vouch. At the block: signerPublicAddress 0x83B2...C7BE (no code, nonce 0), owner 0x3BCe...B621 (no code, nonce 4), totalSupply 21, no ETH held, EIP-1967 slot empty.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the verified source has none, and selectors 0x1626ba7e and 0x20c13b0b are absent from the runtime code.
- Ruled out: a setter for the signer: the constructor is the only write that sets signerPublicAddress; decentralize zeroes it and renounces ownership; the setSigner(address) selector is absent.
- Ruled out: a proxy or upgrade: the EIP-1967 implementation slot is zero and the upgradeTo and upgradeToAndCall selectors are absent.
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity's ecrecover builtin with all gas; no gas figure is pinned, so warming the signer does not change the empty recovery.
- Ruled out: another mint path: mint is the only function that calls _safeMint; the rest are views and transfer or approval overrides that revert.
- Ruled out: a closed path: owner and signer are set at the block, mint has no pause, cap or window, and 21 tokens exist; decentralize is the owner's only write and would end minting rather than replace the signer.
- Ruled out: an EIP-7702 delegation at the signer: it still recovers under EIP-8151.
- Ruled out: funds at stake: the contract holds no ETH; its 21 tokens are non-transferable and stay with their holders.
- Ruled out: a sender gas limit: the dossier lists no replay or failing transaction, and the recovery forwards all gas.
- Ruled out: other copies: the row stands for this address alone (copies: 1).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-22: unfixed no-vouch -> third-party (PQ-17 rulings #3442, #3437; #4368).

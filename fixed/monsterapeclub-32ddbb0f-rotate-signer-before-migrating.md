---
id: monsterapeclub-32ddbb0f-rotate-signer-before-migrating
format: 2
title: Monster Ape Club presale stops if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x32ddbb0fc65bb53e1f7d6dc1c2a713e9a695b75b'
  name: MonsterApeClub
  code: verified
  code_url: https://etherscan.io/address/0x32ddbb0fc65bb53e1f7d6dc1c2a713e9a695b75b#code
  copies: 1
  admin: '0xab933d06742095c526d6ae2590ca6cbcf355f632'
value:
  usd: 24
  whose: operator
  basis: held
activity:
  txs_90d: 94
impact: liveness
action: Set a new presale signer with initialize before the current signer's account takes real code, if the presale
  is ever reopened.
evidence_level: source
checks:
- id: ecdsa
  source: '0x32ddbb0fc65bb53e1f7d6dc1c2a713e9a695b75b'
  file: /contracts/MonsterApeClub.sol
  line: 65
  has: address signer = ECDSA.recover(keccak256(abi.encode(_timestamp, _amount)), _signature);
  says: buy recovers the presale signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: root
  source: '0x32ddbb0fc65bb53e1f7d6dc1c2a713e9a695b75b'
  file: /contracts/MonsterApeClub.sol
  line: 66
  has: require(signer == root, "Not authorized to mint");
  says: the recovered address must equal the stored signer root
  for:
  - evidence-1
  - justification
  - what
- id: window
  source: '0x32ddbb0fc65bb53e1f7d6dc1c2a713e9a695b75b'
  file: /contracts/MonsterApeClub.sol
  line: 69
  has: require(block.timestamp <= end, "Sale ended");
  says: buy reverts after the sale's end time
  for:
  - what
- id: supply
  source: '0x32ddbb0fc65bb53e1f7d6dc1c2a713e9a695b75b'
  file: /contracts/MonsterApeClub.sol
  line: 72
  has: require(nextId.add(_amount) <= mintLimit + 1, "Purchase would exceed apes supply");
  says: buy reverts once nextId passes mintLimit + 1
  for:
  - what
- id: init
  source: '0x32ddbb0fc65bb53e1f7d6dc1c2a713e9a695b75b'
  file: /contracts/MonsterApeClub.sol
  line: 46
  has: address _root, string memory _baseTokenURI) public onlyOwner {
  says: initialize, callable by the owner only, takes a new signer and sale parameters
  for:
  - action
  - evidence-2
  - justification
  - what
- id: initroot
  source: '0x32ddbb0fc65bb53e1f7d6dc1c2a713e9a695b75b'
  file: /contracts/MonsterApeClub.sol
  line: 53
  has: root = _root;
  says: initialize replaces the stored signer
  for:
  - action
  - evidence-2
  - what
- id: withdraw
  source: '0x32ddbb0fc65bb53e1f7d6dc1c2a713e9a695b75b'
  file: /contracts/MonsterApeClub.sol
  line: 147
  has: function withdraw(address payable _to, uint256 _amount) public onlyOwner {
  says: only the owner can withdraw the ETH the contract holds
  for:
  - whose
- id: lib
  source: '0x32ddbb0fc65bb53e1f7d6dc1c2a713e9a695b75b'
  file: openzeppelin-solidity/contracts/utils/cryptography/ECDSA.sol
  line: 79
  has: address signer = ecrecover(hash, v, r, s);
  says: OpenZeppelin's ECDSA.recover calls ecrecover and has no ERC-1271 branch
  for:
  - what
- id: rootslot
  storage: '0x32ddbb0fc65bb53e1f7d6dc1c2a713e9a695b75b'
  slot: 18
  is: '0x000000000000000000000000052ef88e037fb2d00add467d1f26d20adf6258db'
  says: the stored signer root is 0x052e...58db
  for:
  - what
- id: rootcode
  code: '0x052ef88e037fb2d00add467d1f26d20adf6258db'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: end
  call: '0x32ddbb0fc65bb53e1f7d6dc1c2a713e9a695b75b'
  fn: end()(uint256)
  is: '1643727600'
  says: the sale ended at 2022-02-01 15:00 UTC
  for:
  - what
- id: nextid
  call: '0x32ddbb0fc65bb53e1f7d6dc1c2a713e9a695b75b'
  fn: nextId()(uint256)
  is: '7999'
  says: the next token id is 7999
  for:
  - what
- id: mintlimit
  call: '0x32ddbb0fc65bb53e1f7d6dc1c2a713e9a695b75b'
  fn: mintLimit()(uint256)
  is: '7949'
  says: the presale supply limit is 7949, so nextId is past mintLimit + 1
  for:
  - what
- id: owner
  call: '0x32ddbb0fc65bb53e1f7d6dc1c2a713e9a695b75b'
  fn: owner()(address)
  is: '0xab933d06742095c526d6ae2590ca6cbcf355f632'
  says: the owner who can call initialize
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0xab933d06742095c526d6ae2590ca6cbcf355f632'
  is: 205
  says: the owner is a live account that has sent 205 transactions
  for:
  - action
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x32ddbb0fc65bb53e1f7d6dc1c2a713e9a695b75b'
  is: '13541870000000000'
  says: the contract holds 0.01354187 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-32ddbb0f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MonsterApeClub: the presale buy recovers with OpenZeppelin 4.x ECDSA against one stored signer,
    no ERC-1271; the owner, a live plain account, can reopen the sale and set a new signer with initialize. LOW
    to INFORMATIONAL migration notice (PQ-17); dormant (ended 2022-02-01, sold out). Refuter agrees; verify_card
    accepted.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy recovers with OZ ECDSA against the stored signer (ecdsa, root, lib); the owner can reset the window, limits and signer with initialize (init, initroot, owner)"
  claims: "422e9f13fef46cfb6180290aa99fb44ef066935411d607c85c0f0ccc1d356d11"
related: []
---

## What happens

The presale mint needs an ECDSA signature from one stored signer, which the owner sets. The presale ended in February 2022 and sold out, but the owner can reopen it. If the signer's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [buy](https://etherscan.io/address/0x32ddbb0fc65bb53e1f7d6dc1c2a713e9a695b75b#code) recovers the signature with ECDSA and requires it to match the stored signer.
- [initialize](https://etherscan.io/address/0x32ddbb0fc65bb53e1f7d6dc1c2a713e9a695b75b#code), callable by the owner, resets the sale window, the limits and the signer.

## Reviewer notes

### Mechanism

buy(_timestamp, _amount, _signature) (lines 64-83) recovers keccak256(abi.encode(_timestamp, _amount)) with OpenZeppelin's ECDSA.recover (a 4.x release: 64-byte signatures, no tryRecover), which calls ecrecover and nothing else (ECDSA.sol line 79), and requires the result to equal the stored root (line 66). Then it checks the sale window (start, end), the per-address batch limit, the supply (nextId + amount <= mintLimit + 1) and the price. At block 26,438,999 root (slot 18) is 0x052e...58db, an address with no code and nonce 0; end is 1643727600 (2022-02-01) and nextId 7999 is above mintLimit + 1 = 7950, so buy reverts for any amount. initialize (lines 46-55, onlyOwner) sets price, start, end, all limits and root again, so the owner 0xab93...f632 (no code, nonce 205) can reopen the presale and choose its signer. The contract holds 0.01354187 ETH from sales, which only the owner can withdraw (line 147).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: buy uses only ECDSA.recover, which calls ecrecover (ECDSA.sol line 79) and never asks the signer's code.
- Ruled out: the path being closed for good: the window and supply guards are both reset by initialize, which the owner, an account with no code and 205 transactions, can call.
- Ruled out: a direct-call alternative for the signer (PQ-19 step 3): the signer key holds no role besides signing; the owner's buyPublic switch (flipPublicSaleState) and airdrop are a different address's acts, so this stays a stored-key notice.
- Ruled out: a rechecked signature (PQ-15): the signature is checked in the same call that mints, and with the window past no buyer holds a usable voucher.
- Ruled out: the 94 transactions of the last 90 days: the three latest traced use selectors 0xe9ae5c53 and 0xcef6d209, not buy (0x1efd73a5), and recovered nothing here; the dossier's recoveries end at block 14,279,570 (2022).
- Ruled out: copies and proxies: the dossier lists no other address running this code and none pointing here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

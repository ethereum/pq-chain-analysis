---
id: uasiscorp-22d8d30d-fixed-signer
format: 2
title: UASIS CORP minting stops if the fixed signer key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; no setter or upgrade can replace that key.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x22d8d30d75510f442980f41a54af7b6c52dbf8d7'
  name: UASISCorp
  project: uasis-corp
  code: verified
  code_url: https://etherscan.io/address/0x22d8d30d75510f442980f41a54af7b6c52dbf8d7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5a8277e2018ade937e1b4e57fa5fd186c48bdde8'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the mint signer's account free of real code; replacing that key takes a new contract.
evidence_level: source
checks:
- id: compare
  source: '0x22d8d30d75510f442980f41a54af7b6c52dbf8d7'
  file: contracts/UASISCorp.sol
  line: 31
  has: signatureWallet(msg.sender, price, tokenId, amount, _signature) == signAddress
  says: mint requires the voucher for the caller to recover to signAddress
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x22d8d30d75510f442980f41a54af7b6c52dbf8d7'
  file: contracts/UASISCorp.sol
  line: 35
  has: _mint(msg.sender, tokenId, amount, "");
  says: mint gives the tokens to the caller, after the signature check
  for:
  - what
- id: pay
  source: '0x22d8d30d75510f442980f41a54af7b6c52dbf8d7'
  file: contracts/UASISCorp.sol
  line: 26
  has: msg.value == price * amount
  says: the caller pays the price written in the voucher
  for:
  - whose
- id: recover
  source: '0x22d8d30d75510f442980f41a54af7b6c52dbf8d7'
  file: contracts/UASISCorp.sol
  lines:
  - 46
  - 52
  has: return ECDSA.recover(
  says: the voucher signer is recovered with ECDSA over the wallet, price, token id and amount
  for:
  - evidence-1
- id: precompile
  source: '0x22d8d30d75510f442980f41a54af7b6c52dbf8d7'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls ecrecover and passes no fixed gas amount
  for:
  - evidence-1
  - what
- id: zero-fails
  source: '0x22d8d30d75510f442980f41a54af7b6c52dbf8d7'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 170
  - 171
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery is an invalid signature
  for:
  - what
- id: reverts
  source: '0x22d8d30d75510f442980f41a54af7b6c52dbf8d7'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 102
  - 106
  has: _throwError(error);
  says: recover reverts on an invalid signature
  for:
  - what
- id: ctor
  source: '0x22d8d30d75510f442980f41a54af7b6c52dbf8d7'
  file: contracts/UASISCorp.sol
  line: 21
  has: signAddress = _signAddress;
  says: the constructor writes the signer key; no other line of the source assigns it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: whole
  source: '0x22d8d30d75510f442980f41a54af7b6c52dbf8d7'
  file: contracts/UASISCorp.sol
  line: 11
  has: contract UASISCorp is ERC1155, Ownable, ERC1155Burnable, ERC1155Supply {
  says: the contract inherits token and owner code, no upgrade code
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
  - what
- id: owner-uri
  source: '0x22d8d30d75510f442980f41a54af7b6c52dbf8d7'
  file: contracts/UASISCorp.sol
  lines:
  - 38
  - 40
  has: function setURI(string memory newURI) public onlyOwner
  says: one owner function changes the metadata address
  for:
  - notes
- id: withdraw
  source: '0x22d8d30d75510f442980f41a54af7b6c52dbf8d7'
  file: contracts/UASISCorp.sol
  lines:
  - 42
  - 44
  has: payable(msg.sender).transfer(address(this).balance);
  says: the owner withdraws the whole ETH balance, with no voucher
  for:
  - whose
- id: name
  source: '0x22d8d30d75510f442980f41a54af7b6c52dbf8d7'
  file: contracts/UASISCorp.sol
  line: 12
  has: '"UASIS CORP"'
  says: the verified source names UASIS CORP
  for:
  - project
- id: key
  call: '0x22d8d30d75510f442980f41a54af7b6c52dbf8d7'
  fn: signAddress()(address)
  is: '0x6e041105a890e406c5e76cde81ad83231f7661f9'
  says: the signer key at the block
  for:
  - what
- id: key-code
  code: '0x6e041105a890e406c5e76cde81ad83231f7661f9'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - what
- id: key-nonce
  nonce: '0x6e041105a890e406c5e76cde81ad83231f7661f9'
  is: 0
  says: the signer account has sent no transaction; it signs off chain
  for:
  - notes
- id: owner
  call: '0x22d8d30d75510f442980f41a54af7b6c52dbf8d7'
  fn: owner()(address)
  is: '0x5a8277e2018ade937e1b4e57fa5fd186c48bdde8'
  says: the owner at the block
  for:
  - notes
- id: open
  call: '0x22d8d30d75510f442980f41a54af7b6c52dbf8d7'
  fn: mint(uint256,uint256,uint256,bytes)
  args:
  - 0
  - 1
  - 1
  - '0x111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b'
  from: '0x5a8277e2018ade937e1b4e57fa5fd186c48bdde8'
  reverts_with: 'ECDSA: invalid signature'
  says: at the block a mint with a bad signature stops at the signature check, not at a pause or a closed sale;
    the owner gets no exception
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x22d8d30d75510f442980f41a54af7b6c52dbf8d7'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: s1
  call: '0x22d8d30d75510f442980f41a54af7b6c52dbf8d7'
  fn: totalSupply(uint256)(uint256)
  args:
  - 1
  is: 377
  says: supply of token id 1 at the block
  for:
  - evidence-3
- id: s2
  call: '0x22d8d30d75510f442980f41a54af7b6c52dbf8d7'
  fn: totalSupply(uint256)(uint256)
  args:
  - 2
  is: 405
  says: supply of token id 2 at the block
  for:
  - evidence-3
- id: s3
  call: '0x22d8d30d75510f442980f41a54af7b6c52dbf8d7'
  fn: totalSupply(uint256)(uint256)
  args:
  - 3
  is: 52
  says: supply of token id 3 at the block
  for:
  - evidence-3
- id: o1
  call: '0x22d8d30d75510f442980f41a54af7b6c52dbf8d7'
  fn: totalSupply(uint256)(uint256)
  args:
  - 1
  is: 377
  says: supply of token id 1 at block 15,000,000 (June 2022)
  at: 15000000
  for:
  - evidence-3
- id: o2
  call: '0x22d8d30d75510f442980f41a54af7b6c52dbf8d7'
  fn: totalSupply(uint256)(uint256)
  args:
  - 2
  is: 405
  says: supply of token id 2 at block 15,000,000 (June 2022)
  at: 15000000
  for:
  - evidence-3
- id: o3
  call: '0x22d8d30d75510f442980f41a54af7b6c52dbf8d7'
  fn: totalSupply(uint256)(uint256)
  args:
  - 3
  is: 52
  says: supply of token id 3 at block 15,000,000 (June 2022)
  at: 15000000
  for:
  - evidence-3
- id: no-set1
  selector: '0x22d8d30d75510f442980f41a54af7b6c52dbf8d7'
  fn: setSignAddress(address)
  absent: true
  says: no setSignAddress(address) function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-set2
  selector: '0x22d8d30d75510f442980f41a54af7b6c52dbf8d7'
  fn: setSigner(address)
  absent: true
  says: no setSigner(address) function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-up1
  selector: '0x22d8d30d75510f442980f41a54af7b6c52dbf8d7'
  fn: upgradeTo(address)
  absent: true
  says: no upgradeTo(address) function
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
  - what
- id: no-up2
  selector: '0x22d8d30d75510f442980f41a54af7b6c52dbf8d7'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: no upgradeToAndCall(address,bytes) function
  for:
  - upgradeable
- id: impl-slot
  storage: '0x22d8d30d75510f442980f41a54af7b6c52dbf8d7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the standard proxy implementation slot is empty
  for:
  - upgradeable
- id: no-1271
  bytecode: '0x22d8d30d75510f442980f41a54af7b6c52dbf8d7'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns empty for an account with real code unless its own code vouched in that transaction; a
    delegated account still recovers
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-22d8d30d, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-191, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: UASIS CORP: mints need a voucher signed by a key set at deployment, and buyers submit it. PQ-17
    INFORMATIONAL, liveness, unfixed third-party (owner''s 2026-12-19 ruling). The path is open but looks little
    used. Refuter agreed; the reader added that minting is open.'
- who: "reader-191"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: UASIS CORP: mints need a voucher signed by a key set at deployment, and buyers submit it. PQ-17 INFORMATIONAL, liveness, unfixed third-party (own"
  claims: "a089fac7d6f4fbefe84398aed8980da98c17aa63c794faf47fc7db1e14498857"
related: []
---

## What happens

UASIS CORP mints tokens to buyers whose voucher was signed by a key set at deployment. If that key's account takes real code, minting reverts for all: the buyer sends the call and cannot make the key vouch. Minting is open; no function replaces the key. An EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0x22d8d30d75510f442980f41a54af7b6c52dbf8d7#code) recovers the voucher with ECDSA and requires the result to equal the stored signer.
- [The constructor](https://etherscan.io/address/0x22d8d30d75510f442980f41a54af7b6c52dbf8d7#code) sets the signer; the contract has no function to change it.
- [Token ids 1 to 3](https://etherscan.io/address/0x22d8d30d75510f442980f41a54af7b6c52dbf8d7) exist; their supplies are the same as in June 2022.

## Reviewer notes

### Mechanism

mint (UASISCorp.sol 24-36) requires msg.value == price * amount (26) and signatureWallet(msg.sender, price, tokenId, amount, _signature) == signAddress (31), then mints to msg.sender (35). signatureWallet (46-52) calls OpenZeppelin ECDSA.recover, which calls ecrecover (ECDSA.sol 169) and reverts on an empty answer (170-171, 102-106). signAddress is written in the constructor (21) and nowhere else; the contract is not a proxy. At the block it is 0x6e041105a890e406c5e76cde81ad83231f7661f9, with no code and nonce 0 (it signs off chain; presumed live). Once that account has real code, every voucher recovers to nothing and mint reverts, for the owner too: mint is the one function that creates tokens. Amended text: the voucher names the caller, so the buyer sends the call, the signer's code does not run in it, and the buyer who loses the mint cannot make the signer vouch (third-party). The path is open at the block: no pause, cap or date; a bad signature is refused at the signature check. It looks little used: the supplies of ids 1 to 3 (377, 405, 52) equal those at block 15,000,000. Transfers, burns and the owner's setURI and withdraw need no voucher, so nothing locks.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the runtime code has no 1626ba7e selector and mint never asks the signer's account.
- Ruled out: a setter or an upgrade for the key: the source assigns signAddress only in the constructor; the owner's functions are setURI, withdraw and Ownable's; no upgrade selector, and the implementation slot is empty. The scaffold's delegate-call hint has no matching upgrade code in the source.
- Ruled out: a direct path: mint is the one caller of _mint in the source, and the owner has no mint without a voucher.
- Ruled out: an unset key or one that already has code: the signer is a non-zero account with no code at the block.
- Ruled out: a path closed for good: mint has no pause, cap or end date. Whether the team still issues vouchers is not known; the equal supplies since June 2022 suggest little or no minting, but mints and burns could cancel out.
- Ruled out: a voucher another party already acted on (a rated finding): the buyer pays in the same call that checks the voucher, so a refused mint takes no payment.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards the gas left.
- Ruled out: tokens held here: only ETH (zero) was read, so the card does not say the contract holds nothing.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.

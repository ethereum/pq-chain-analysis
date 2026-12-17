---
id: adventurersofether-00139fdd-rotate-signer-before-migrating
format: 2
title: Whitelist mint signature is compared with a signer that reads zero
status: candidate
severity: INFORMATIONAL
justification: The signer reads the zero address; a signer the owner sets later is compared with the recovered address.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00139fdd8f2bb8b4376aab2435c44981ec34e7e0'
  name: AdventurersOfEther
  code: verified
  code_url: https://etherscan.io/address/0x00139fdd8f2bb8b4376aab2435c44981ec34e7e0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5764043a4be77daec8136bf5a28ee786fb1b9f78'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name-line
  source: '0x00139fdd8f2bb8b4376aab2435c44981ec34e7e0'
  file: contracts/nft/Adventurers721.sol
  line: 13
  has: contract AdventurersOfEther is
  says: the contract declaration line names AdventurersOfEther
  for:
  - name
- id: mint-fn
  source: '0x00139fdd8f2bb8b4376aab2435c44981ec34e7e0'
  file: contracts/nft/adventurer/WhiteList.sol
  lines:
  - 30
  - 44
  has: function mintSelected(
  says: the whole signed function, from its header to its closing brace
  for:
  - evidence-1
  - what
- id: sign-cmp
  source: '0x00139fdd8f2bb8b4376aab2435c44981ec34e7e0'
  file: contracts/nft/adventurer/WhiteList.sol
  line: 38
  has: 'require(ECDSA.recover(_digest, _signature) == signer, "eip-712: invalid signature");'
  says: the recovered address is compared with signer
  for:
  - evidence-1
  - justification
  - what
- id: disabled-line
  source: '0x00139fdd8f2bb8b4376aab2435c44981ec34e7e0'
  file: contracts/nft/adventurer/WhiteList.sol
  line: 33
  has: 'require(signer != address(0), "eip-712: whitelist mint disabled");'
  says: the mint requires a non-zero signer, else reverts with the whitelist-disabled message
  for:
  - what
- id: mint-call
  source: '0x00139fdd8f2bb8b4376aab2435c44981ec34e7e0'
  file: contracts/nft/adventurer/WhiteList.sol
  line: 43
  has: return _mint(msg.sender, _count);
  says: the signed function calls _mint
  for:
  - what
- id: mint-helper
  source: '0x00139fdd8f2bb8b4376aab2435c44981ec34e7e0'
  file: contracts/nft/adventurer/ERC721.sol
  line: 54
  has: function _mint(address _to, uint256 _amount)
  says: header of _mint
  for:
  - what
- id: cap-line
  source: '0x00139fdd8f2bb8b4376aab2435c44981ec34e7e0'
  file: contracts/nft/adventurer/ERC721.sol
  line: 58
  has: require(_minted + _amount - 1 < maxSupply, "tokens are over");
  says: _mint requires the new count to stay below maxSupply
  for:
  - what
- id: setter
  source: '0x00139fdd8f2bb8b4376aab2435c44981ec34e7e0'
  file: contracts/nft/adventurer/WhiteList.sol
  line: 26
  has: function setSigner(address _value) external onlyOwner {
  says: setSigner carries the onlyOwner modifier
  for:
  - justification
  - what
- id: modifier
  source: '0x00139fdd8f2bb8b4376aab2435c44981ec34e7e0'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 43
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner compares the caller with owner()
  for:
  - what
- id: signer
  call: '0x00139fdd8f2bb8b4376aab2435c44981ec34e7e0'
  fn: signer()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the stored signer reads the zero address at the block
  for:
  - evidence-2
  - justification
  - what
- id: cap
  call: '0x00139fdd8f2bb8b4376aab2435c44981ec34e7e0'
  fn: maxSupply()(uint256)
  is: 0
  says: maxSupply reads 0 at the block
  for:
  - what
- id: disabled-probe
  call: '0x00139fdd8f2bb8b4376aab2435c44981ec34e7e0'
  fn: mintSelected(uint256,uint256,bytes)
  args:
  - 1
  - 0
  - 0x
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'eip-712: whitelist mint disabled'
  says: mintSelected reverts with the whitelist-disabled message at the block
  for:
  - what
- id: owner
  call: '0x00139fdd8f2bb8b4376aab2435c44981ec34e7e0'
  fn: owner()(address)
  is: '0x5764043a4be77daec8136bf5a28ee786fb1b9f78'
  says: the owner the guard compares the caller with
  for:
  - notes
- id: owner-code
  code: '0x5764043a4be77daec8136bf5a28ee786fb1b9f78'
  is: contract
  says: the owner address holds code at the block
  for:
  - notes
- id: rotate-guard
  call: '0x00139fdd8f2bb8b4376aab2435c44981ec34e7e0'
  fn: setSigner(address)
  args:
  - '0x0000000000000000000000000000000000000002'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: setSigner refuses a caller that is not the owner
  for:
  - what
- id: rotate-ok
  call: '0x00139fdd8f2bb8b4376aab2435c44981ec34e7e0'
  from: '0x5764043a4be77daec8136bf5a28ee786fb1b9f78'
  reverts: false
  says: the same call from the owner address passes the guard
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000002'
  for:
  - notes
- id: setmax
  source: '0x00139fdd8f2bb8b4376aab2435c44981ec34e7e0'
  file: contracts/nft/adventurer/ERC721.sol
  line: 31
  has: function setMaxSupply(uint256 _maxSupply) external onlyOwner {
  says: setMaxSupply carries the onlyOwner modifier
  for:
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
- who: r-0x00139fdd, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: 'agree: action empty: the card should ideally say owner must set a signer that has no code before migrating,
    a wording gap not a defect'
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signer reads the zero address; a signer the owner sets later is compared
    with the recovered address. (candidate); the refuter was agree, with these remarks the reader accepted as wording
    or stated limits: action empty: the card should ideally say owner must set a signer that has no code before
    migrating, a wording gap not a defect.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signer() returns zero, disabled-probe shows the revert, setter/modifier/rotate-guard show the owner guard on setSigner: the mint path is stated closed as read."
  claims: "cd7c2a08879dd6c4fbcaf7523f5216e8034039f5bf810a5e2db46920fdc460d1"
related: []
---

## What happens

The whitelist mint compares the signature's recovered address with the stored signer. The signer reads the zero address, so the mint reverts with its disabled message. The mint helper needs the count below maxSupply, which reads 0; setMaxSupply and setSigner are owner-guarded.

## Evidence

- [mintSelected](https://etherscan.io/address/0x00139fdd8f2bb8b4376aab2435c44981ec34e7e0#code) compares the recovered address with signer.
- [The signer getter](https://etherscan.io/address/0x00139fdd8f2bb8b4376aab2435c44981ec34e7e0#readContract) reads the zero address at the block.

## Reviewer notes

### Mechanism

mint-fn is the whole signed function; sign-cmp compares the ECDSA recovery with signer; disabled-line and disabled-probe show the zero-signer revert; setter, modifier and rotate-guard show the owner guard; owner and owner-code read the owner; cap, cap-line, mint-call and mint-helper show the supply bound on the mint path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: owner-code reads the owner as an address that holds code, so how it reaches setSigner is not read here; rotate-ok shows only that a call from the owner address passes the guard.

### Questions

- How does the owner account (an address that holds code) reach setSigner? Not read here.
- Does a valid signature mint once a signer is set? Not tested: maxSupply reads 0 and the minted count is a private variable.
- Other mint paths of the contract are not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

---
id: etftoken-5ee3e5f5-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: The signed path recovers with ECDSA; the holder's own approve call is declared in the source.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5ee3e5f5bbbd458fd7cf0030c0fd2ddc6b5f41c2'
  name: ETFToken
  code: verified
  code_url: https://etherscan.io/address/0x3e53845653498cc4322a5969a3d2c61d983c1e70#code
  proxy_of: '0x3e53845653498cc4322a5969a3d2c61d983c1e70'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: impl-name
  source: '0x3e53845653498cc4322a5969a3d2c61d983c1e70'
  file: ETFToken.sol
  line: 3278
  has: contract ETFToken is
  says: the implementation's source declares contract ETFToken
  for:
  - name
- id: proxy-slot
  storage: '0x5ee3e5f5bbbd458fd7cf0030c0fd2ddc6b5f41c2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003e53845653498cc4322a5969a3d2c61d983c1e70'
  says: the proxy holds the implementation address in its EIP-1967 implementation slot
  for:
  - evidence-3
  - proxy_of
- id: upgrade-guard
  source: '0x3e53845653498cc4322a5969a3d2c61d983c1e70'
  file: ETFToken.sol
  lines:
  - 3555
  - 3558
  has: onlyRole(UPGRADER_ROLE)
  says: the implementation's _authorizeUpgrade carries the UPGRADER_ROLE modifier
  for:
  - upgradeable
- id: permit-head
  source: '0x3e53845653498cc4322a5969a3d2c61d983c1e70'
  file: ETFToken.sol
  line: 3136
  has: function permit(
  says: permit is declared at this line
  for:
  - what
- id: permit-body
  source: '0x3e53845653498cc4322a5969a3d2c61d983c1e70'
  file: ETFToken.sol
  lines:
  - 3136
  - 3155
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: the whole permit function recovers the signer with the ECDSA library
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x3e53845653498cc4322a5969a3d2c61d983c1e70'
  file: ETFToken.sol
  line: 2761
  has: address signer = ecrecover(hash, v, r, s);
  says: the library's recover for v, r, s calls ecrecover
  for:
  - what
- id: compare
  source: '0x3e53845653498cc4322a5969a3d2c61d983c1e70'
  file: ETFToken.sol
  line: 3152
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the recovered signer to equal the owner argument
  for:
  - evidence-1
  - what
- id: act
  source: '0x3e53845653498cc4322a5969a3d2c61d983c1e70'
  file: ETFToken.sol
  line: 3154
  has: _approve(owner, spender, value);
  says: permit then calls _approve for the owner and spender
  for:
  - what
- id: deadline
  source: '0x3e53845653498cc4322a5969a3d2c61d983c1e70'
  file: ETFToken.sol
  lines:
  - 3145
  - 3147
  has: require(block.timestamp <= deadline
  says: permit requires the block timestamp to be at most the deadline argument, then uses the owner's nonce
  for:
  - notes
- id: no-1271
  bytecode: '0x3e53845653498cc4322a5969a3d2c61d983c1e70'
  has: 1626ba7e
  absent: true
  says: the implementation's runtime code does not contain the ERC-1271 selector 1626ba7e
  for:
  - what
- id: twin-head
  source: '0x3e53845653498cc4322a5969a3d2c61d983c1e70'
  file: ETFToken.sol
  line: 2243
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: approve is declared at this line
  for:
  - what
- id: twin-owner
  source: '0x3e53845653498cc4322a5969a3d2c61d983c1e70'
  file: ETFToken.sol
  line: 2244
  has: address owner = _msgSender();
  says: approve takes the owner from the caller
  for:
  - evidence-2
- id: twin-act
  source: '0x3e53845653498cc4322a5969a3d2c61d983c1e70'
  file: ETFToken.sol
  line: 2245
  has: _approve(owner, spender, amount);
  says: approve calls _approve for the caller and the spender
  for:
  - evidence-2
  - justification
- id: twin-call
  call: '0x5ee3e5f5bbbd458fd7cf0030c0fd2ddc6b5f41c2'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000a5'
  - '1000'
  from: '0x54b098544e7Bb28D022A08BbFf5DCcbc3Cbf29E5'
  is: 'true'
  says: an approve call from a key's address returns true
  for:
  - what
- id: supply-head
  source: '0x3e53845653498cc4322a5969a3d2c61d983c1e70'
  file: ETFToken.sol
  line: 2201
  has: function totalSupply() public view virtual override returns (uint256) {
  says: totalSupply is declared at this line
  for:
  - what
- id: supply
  call: '0x5ee3e5f5bbbd458fd7cf0030c0fd2ddc6b5f41c2'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: valid
  call: '0x5ee3e5f5bbbd458fd7cf0030c0fd2ddc6b5f41c2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x54b098544e7Bb28D022A08BbFf5DCcbc3Cbf29E5'
  - '0x00000000000000000000000000000000000000a5'
  - '1000'
  - '4102444800'
  - 27
  - '0x3308d5bf73312c8309d92662f1c0b0c58dbb242b10c3b94fd89d6ba540b59670'
  - '0x0820ccb58b38424fed0405f6d330511635e80a27fcf4cb96b9b25010d158099b'
  is: ''
  says: a permit call with a valid signature from a key's address does not revert
  for:
  - notes
- id: stub-owner
  call: '0x5ee3e5f5bbbd458fd7cf0030c0fd2ddc6b5f41c2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000e1'
  - '0x00000000000000000000000000000000000000a5'
  - '1000'
  - '4102444800'
  - 27
  - '0x3308d5bf73312c8309d92662f1c0b0c58dbb242b10c3b94fd89d6ba540b59670'
  - '0x0820ccb58b38424fed0405f6d330511635e80a27fcf4cb96b9b25010d158099b'
  override:
    '0x00000000000000000000000000000000000000e1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same call naming an owner whose code returns the ERC-1271 magic value reverts with invalid signature
  for:
  - what
- id: plain-owner
  call: '0x5ee3e5f5bbbd458fd7cf0030c0fd2ddc6b5f41c2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000e1'
  - '0x00000000000000000000000000000000000000a5'
  - '1000'
  - '4102444800'
  - 27
  - '0x3308d5bf73312c8309d92662f1c0b0c58dbb242b10c3b94fd89d6ba540b59670'
  - '0x0820ccb58b38424fed0405f6d330511635e80a27fcf4cb96b9b25010d158099b'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same call without that code reverts with invalid signature
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5ee3e5f5bbbd458fd7cf0030c0fd2ddc6b5f41c2'
  is: '0'
  says: the proxy's ETH balance reads 0
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x5ee3e5f5, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: The signed path recovers with ECDSA; the holder''s own approve call is declared
    in the source. (candidate); the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: permit (whole-function check 3136-3155, header, ecrecover line 2761, own compare line 3152, _approve line 3154), no 1626ba7e in the bytecode, stub-owner vs plain-owner differential changes only the owner's code and the stub returns the magic value, direct twin approve (header 2243, owner 2244, _approve 2245) with a call returning true, supply 0 and ETH 0 read. Source has one permit and one approve and no BySig function. The deadline is left as a stated open question of a candidate."
  claims: "652a5020af1e7ac6fb786e06f89b38b598c3739ac1cdfbff6039b9938d43ec45"
related: []
---

## What happens

permit recovers the signer with ECDSA, requires it to equal the owner, then approves. An owner whose code answers the ERC-1271 magic value is rejected like one without code. The holder's own approve call returns true. Total supply reads 0.

## Evidence

- [permit](https://etherscan.io/address/0x3e53845653498cc4322a5969a3d2c61d983c1e70#code) recovers with ECDSA and compares the signer with the owner.
- [approve](https://etherscan.io/address/0x3e53845653498cc4322a5969a3d2c61d983c1e70#code) takes the owner from the caller and approves the spender.
- [The proxy](https://etherscan.io/address/0x5ee3e5f5bbbd458fd7cf0030c0fd2ddc6b5f41c2#code) holds the implementation address in its EIP-1967 implementation slot.

## Reviewer notes

### Mechanism

permit-body recovers with ecrecover (library line ecrecover) and compare requires the signer to equal owner; act approves. deadline reads the timestamp guard and the nonce use. twin-head, twin-owner and twin-act are the direct twin; twin-call returns true. no-1271, stub-owner and plain-owner: the stub's magic value does not change the revert.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: no-1271 shows the selector absent from the implementation and stub-owner reverts like plain-owner.
- Ruled out: Total supply and ETH balance: supply reads 0, eth reads 0.

### Questions

- The deadline is a permit argument (deadline check), so whether any holder's signature is unexpired is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

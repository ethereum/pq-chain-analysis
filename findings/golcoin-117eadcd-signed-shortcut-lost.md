---
id: golcoin-117eadcd-signed-shortcut-lost
format: 2
title: GOLCOIN permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x117eadcd5842cb175ee4ccbdd98256e2dda45162'
  name: GOLCOIN
  code: verified
  code_url: https://etherscan.io/address/0x117eadcd5842cb175ee4ccbdd98256e2dda45162#code
  copies: 2
  family: 4fb68d535a46fd3c74e6924cc19e6697
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to call approve directly; permit stops working for them.
evidence_level: source
checks:
- id: impl-code
  code: '0x117eadcd5842cb175ee4ccbdd98256e2dda45162'
  is: contract
  bytes: 24194
  says: the address holds the 24,194-byte GOLCOIN code
  for:
  - notes
- id: impl-not-proxy
  storage: '0x117eadcd5842cb175ee4ccbdd98256e2dda45162'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot at this address is zero, so it is not a proxy
  for:
  - notes
- id: impl-slot0
  storage: '0x117eadcd5842cb175ee4ccbdd98256e2dda45162'
  slot: 0
  is: 0
  says: 'the Initializable word at slot 0 is zero: the initializer has not run here'
  for:
  - evidence-2
  - what
- id: impl-name
  call: '0x117eadcd5842cb175ee4ccbdd98256e2dda45162'
  fn: name()(string)
  is: ''
  says: the token name is unset at this address
  for:
  - evidence-2
  - what
- id: impl-symbol
  call: '0x117eadcd5842cb175ee4ccbdd98256e2dda45162'
  fn: symbol()(string)
  is: ''
  says: the token symbol is unset at this address
  for:
  - evidence-2
  - what
- id: impl-supply
  call: '0x117eadcd5842cb175ee4ccbdd98256e2dda45162'
  fn: totalSupply()(uint256)
  is: '0'
  says: no token supply exists at this address
  for:
  - evidence-2
  - what
- id: init-open
  call: '0x117eadcd5842cb175ee4ccbdd98256e2dda45162'
  fn: initialize()()
  from: '0x000000000000000000000000000000000000dEaD'
  is: ''
  says: 'initialize succeeds from an arbitrary caller at the block: the initializer is open'
  for:
  - evidence-2
  - what
- id: init-fn
  source: '0x117eadcd5842cb175ee4ccbdd98256e2dda45162'
  file: GOLCOIN.sol
  line: 2741
  has: function initialize() initializer public {
  says: initialize is public behind the initializer modifier
  for:
  - evidence-2
  - what
- id: impl-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x117eadcd5842cb175ee4ccbdd98256e2dda45162'
  is: '0'
  says: the address holds no ETH at the block
  for:
  - notes
- id: proxy-impl
  storage: '0xb4f5d30d145a0bd70af1b3c9c50f0f318d3494da'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000117eadcd5842cb175ee4ccbdd98256e2dda45162'
  says: the proxy's EIP-1967 implementation slot names this address
  for:
  - evidence-3
- id: proxy-code
  code: '0xb4f5d30d145a0bd70af1b3c9c50f0f318d3494da'
  is: contract
  bytes: 1115
  says: the proxy is a contract of 1,115 bytes at the block
  for:
  - evidence-3
- id: proxy-init
  storage: '0xb4f5d30d145a0bd70af1b3c9c50f0f318d3494da'
  slot: 0
  is: 1
  says: 'the proxy is initialized: the Initializable word at slot 0 is 1'
  for:
  - evidence-3
- id: proxy-init-revert
  call: '0xb4f5d30d145a0bd70af1b3c9c50f0f318d3494da'
  fn: initialize()()
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize on the proxy reverts as already initialized
  for:
  - notes
- id: proxy-name
  call: '0xb4f5d30d145a0bd70af1b3c9c50f0f318d3494da'
  fn: name()(string)
  is: GOLCOIN
  says: the proxy's token name is GOLCOIN
  for:
  - evidence-3
- id: proxy-symbol
  call: '0xb4f5d30d145a0bd70af1b3c9c50f0f318d3494da'
  fn: symbol()(string)
  is: GOL
  says: the proxy's token symbol is GOL
  for:
  - evidence-3
- id: proxy-supply
  call: '0xb4f5d30d145a0bd70af1b3c9c50f0f318d3494da'
  fn: totalSupply()(uint256)
  is: '240000000000000000000000000'
  says: the proxy holds the 240,000,000 GOL token supply
  for:
  - evidence-3
- id: proxy-paused
  call: '0xb4f5d30d145a0bd70af1b3c9c50f0f318d3494da'
  fn: paused()(bool)
  is: false
  says: the token at the proxy is not paused at the block
  for:
  - evidence-3
- id: permit-sel
  selector: '0x117eadcd5842cb175ee4ccbdd98256e2dda45162'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - action
  - evidence-1
  - what
- id: approve-sel
  selector: '0x117eadcd5842cb175ee4ccbdd98256e2dda45162'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - evidence-1
  - what
- id: permit-recover
  source: '0x117eadcd5842cb175ee4ccbdd98256e2dda45162'
  file: GOLCOIN.sol
  line: 2625
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x117eadcd5842cb175ee4ccbdd98256e2dda45162'
  file: GOLCOIN.sol
  line: 2626
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the recovered signer to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x117eadcd5842cb175ee4ccbdd98256e2dda45162'
  file: GOLCOIN.sol
  line: 2628
  has: _approve(owner, spender, value);
  says: permit sets the allowance after the check
  for:
  - what
- id: approve-body
  source: '0x117eadcd5842cb175ee4ccbdd98256e2dda45162'
  file: GOLCOIN.sol
  lines:
  - 2298
  - 2302
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-ecrecover
  source: '0x117eadcd5842cb175ee4ccbdd98256e2dda45162'
  file: GOLCOIN.sol
  line: 520
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile directly
  for:
  - justification
  - what
- id: ecdsa-zero
  source: '0x117eadcd5842cb175ee4ccbdd98256e2dda45162'
  file: GOLCOIN.sol
  line: 521
  has: if (signer == address(0)) {
  says: an empty recovery is treated as an invalid signature
  for:
  - justification
  - what
- id: ecdsa-revert
  source: '0x117eadcd5842cb175ee4ccbdd98256e2dda45162'
  file: GOLCOIN.sol
  lines:
  - 538
  - 541
  has: (address recovered, RecoverError error) = tryRecover(hash, v, r, s);
  says: recover reverts when the recovery fails
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0x117eadcd5842cb175ee4ccbdd98256e2dda45162'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x117eadcd5842cb175ee4ccbdd98256e2dda45162'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy ERC-1271 selector
  for:
  - evidence-1
  - justification
  - what
- id: init-mod
  source: '0x117eadcd5842cb175ee4ccbdd98256e2dda45162'
  file: GOLCOIN.sol
  lines:
  - 951
  - 954
  has: '"Initializable: contract is already initialized"'
  says: the initializer modifier allows the first call while the flag is unset
  for:
  - evidence-2
  - what
- id: init-mint
  source: '0x117eadcd5842cb175ee4ccbdd98256e2dda45162'
  file: GOLCOIN.sol
  line: 2751
  has: _mint(msg.sender, 290000000 * 10 ** decimals());
  says: initialize mints 290,000,000 GOL to the caller
  for:
  - evidence-2
  - what
- id: init-public
  source: '0x117eadcd5842cb175ee4ccbdd98256e2dda45162'
  file: GOLCOIN.sol
  lines:
  - 2741
  - 2754
  has: function initialize() initializer public {
  says: initialize is public and guarded only by the one-time initializer modifier
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-117eadcd-2, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter objected to removal: initializer open (slot 0 zero), initialize() mints 290,000,000 GOL
    to caller; converted to confirmed PQ-19 INFORMATIONAL card: never-initialized GOLCOIN implementation, permit
    ECDSA-only with no ERC-1271 path beside direct approve, live proxy 0xb4f5d30d runs the code with 240,000,000
    GOL supply; resubmitted and refuter agreed'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: the implementation is never initialized with an open initialize minting 290M GOL, permit recovers with ECDSA and compares to the holder with no ERC-1271 path, approve is direct, and the live proxy runs the same code with 240M GOL supply. All 31 checks pass."
  claims: "1ec0800a498951f84f42b585f3c10d434c3f70c26a646757f0f38af83b934126"
related: []
---

## What happens

This address holds the GOLCOIN code, never initialized: no name, symbol or supply; anyone can call initialize to mint 290M GOL. Permit recovers a holder's ECDSA signature; approve is direct. A holder whose account takes real code loses permit; a 7702 delegation keeps it, and approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x117eadcd5842cb175ee4ccbdd98256e2dda45162#code) recovers the signer with ECDSA and requires it to equal the holder; approve sets the allowance directly.
- The [contract](https://etherscan.io/address/0x117eadcd5842cb175ee4ccbdd98256e2dda45162#code) was never initialized: slot 0 is zero, name and symbol are empty, supply is 0, and initialize() succeeds from any caller.
- The live proxy [0xb4f5d30d](https://etherscan.io/address/0xb4f5d30d145a0bd70af1b3c9c50f0f318d3494da) names this address in its EIP-1967 implementation slot and runs the same code with a 240,000,000 GOL supply.

## Reviewer notes

### Mechanism

GOLCOIN is an OpenZeppelin upgradeable ERC-20 with permit and access control. permit (GOLCOIN.sol lines 2610-2630) checks the deadline, hashes the EIP-712 permit with the holder's nonce, calls ECDSAUpgradeable.recover (line 2625), which calls ecrecover (line 520) and reverts on an empty result (lines 521-522, 538-541), requires signer == owner (line 2626) and calls _approve (line 2628). approve (lines 2298-2302) sets the caller's own allowance. Neither ERC-1271 selector is in the runtime code. At this address the initializer has not run (slot 0 zero): name and symbol are empty, supply is 0, and initialize() (lines 2741-2754) is open to anyone, minting 290,000,000 GOL to msg.sender and granting all roles. The live EIP-1967 proxy 0xb4f5d30d names this implementation and runs the same code with its own initialized, unpaused state and a 240,000,000 GOL supply. Under EIP-8151 ecrecover returns nothing for a holder whose account has real code, so permit reverts for such a holder while approve stays open; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the code, and permit never calls the holder's account.
- Ruled out: a fixed gas amount on the recovery: recover calls the ecrecover prebuilt with no gas argument, so all remaining gas is forwarded.
- Ruled out: a signature another party already holds and acts on later: permit recovers and uses the signature in the same call.
- Ruled out: a closed path: permit is live on the proxy at the block, and initialize is open at this address.
- Ruled out: the proxy as this address: the proxy 0xb4f5d30d has its own row (signed-shortcut-lost|0xb4f5d30d145a0bd70af1b3c9c50f0f318d3494da); this card covers this implementation address, which was never initialized.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

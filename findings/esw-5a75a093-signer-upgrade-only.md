---
id: esw-5a75a093-signer-upgrade-only
format: 2
title: ESW minting stops if the oracle account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Migration notice: if the oracle account takes real code, users cannot mint ESW until an upgrade
  replaces the key.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5a75a093747b72a0e14056352751edf03518031d'
  name: ESW
  code: verified
  code_url: https://etherscan.io/address/0x6030ee6cc813b2ab95d9e822699eb600e7702d92#code
  proxy_of: '0x6030ee6cc813b2ab95d9e822699eb600e7702d92'
  copies: 1
  upgradeable: 'yes'
  admin: '0x6941d1a112771fcd5e6fe7f7ebd674d495ddbf27'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Upgrade the token to a new oracle signer before the oracle account takes real code, and ask the key holder
  to keep it free of contract code.
evidence_level: source
checks:
- id: mint-signed
  source: '0x6030ee6cc813b2ab95d9e822699eb600e7702d92'
  file: ESW.sol
  lines:
  - 1450
  - 1472
  has: _recoverSigner(message, sig) == getOracle()
  says: mintSigned requires the recovered voucher signer to equal getOracle()
  for:
  - evidence-1
  - justification
  - what
- id: mint-recipient
  source: '0x6030ee6cc813b2ab95d9e822699eb600e7702d92'
  file: ESW.sol
  lines:
  - 1450
  - 1456
  has: require(recipient == msg.sender, "ESW:sender");
  says: mintSigned requires the caller to be the recipient of the minted tokens
  for:
  - what
- id: mint-to-caller
  source: '0x6030ee6cc813b2ab95d9e822699eb600e7702d92'
  file: ESW.sol
  lines:
  - 1563
  - 1574
  has: super._mint(recipient, amount);
  says: _mintAllowed checks the cap and the oracle's mint limit, then mints to the recipient
  for:
  - evidence-3
  - what
- id: ecrecover
  source: '0x6030ee6cc813b2ab95d9e822699eb600e7702d92'
  file: ESW.sol
  line: 1086
  has: return ecrecover(message, v, r, s);
  says: _recoverSigner recovers the signature signer address with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: get-oracle
  source: '0x6030ee6cc813b2ab95d9e822699eb600e7702d92'
  file: ESW.sol
  lines:
  - 1502
  - 1518
  has: 'block.number >= minterChangeBlock ? firstMinter : secondMinter'
  says: getOracle returns the constant firstMinter or secondMinter based on isFirstMinter and the block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: first-minter
  source: '0x6030ee6cc813b2ab95d9e822699eb600e7702d92'
  file: ESW.sol
  lines:
  - 1327
  - 1328
  has: address public constant firstMinter = 0xdeb5A983AdC9b25b8A96ae43a65953Ded3939de6;
  says: firstMinter is a constant address declared in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: oracle
  call: '0x5a75a093747b72a0e14056352751edf03518031d'
  fn: getOracle()(address)
  is: '0xdeb5a983adc9b25b8a96ae43a65953ded3939de6'
  says: getOracle() returns firstMinter at the pinned block
  for:
  - evidence-1
  - what
- id: oracle-eoa
  code: '0xdeb5a983adc9b25b8a96ae43a65953ded3939de6'
  is: empty
  says: the oracle address has no contract code at the pinned block
  for:
  - evidence-3
  - justification
  - what
- id: mint-limit
  call: '0x5a75a093747b72a0e14056352751edf03518031d'
  fn: getMintLimit(address)(uint256)
  args:
  - '0xdeb5a983adc9b25b8a96ae43a65953ded3939de6'
  is: 157050444610636000000000000
  says: the oracle's mint limit is nonzero at the pinned block
  for:
  - evidence-3
  - what
- id: total-supply
  call: '0x5a75a093747b72a0e14056352751edf03518031d'
  fn: totalSupply()(uint256)
  is: 42949555389364000000000000
  says: the token's total supply is below the maximum at the pinned block
  for:
  - evidence-3
  - what
- id: max-supply
  source: '0x6030ee6cc813b2ab95d9e822699eb600e7702d92'
  file: ESW.sol
  line: 1325
  has: uint256 public constant MAXIMUM_SUPPLY = 200_000_000e18;
  says: the maximum supply is the constant 200,000,000 ESW
  for:
  - evidence-3
  - what
- id: impl-slot
  storage: '0x5a75a093747b72a0e14056352751edf03518031d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x6030ee6cc813b2ab95d9e822699eb600e7702d92'
  says: the EIP-1967 implementation slot holds the ESW implementation
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-slot
  storage: '0x5a75a093747b72a0e14056352751edf03518031d'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x6941d1a112771fcd5e6fe7f7ebd674d495ddbf27'
  says: the EIP-1967 admin slot holds the admin contract
  for:
  - action
  - evidence-2
  - justification
  - what
- id: proxy-upgrade
  source: '0x5a75a093747b72a0e14056352751edf03518031d'
  file: TransparentUpgradeableProxy.sol
  lines:
  - 418
  - 420
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the proxy's implementation can be upgraded by its admin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: if-admin
  source: '0x5a75a093747b72a0e14056352751edf03518031d'
  file: TransparentUpgradeableProxy.sol
  lines:
  - 366
  - 368
  has: if (msg.sender == _admin()) {
  says: the proxy runs its admin functions only for its EIP-1967 admin
  for:
  - action
  - evidence-2
  - what
- id: admin-owner
  call: '0x6941d1a112771fcd5e6fe7f7ebd674d495ddbf27'
  fn: owner()(address)
  is: '0x63c14af322c9cd4c915454c0e7ff5ba98a23be4f'
  says: the admin contract's owner is 0x63c14af322C9Cd4C915454c0E7fF5Ba98a23Be4f
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  code: '0x63c14af322c9cd4c915454c0e7ff5ba98a23be4f'
  is: empty
  says: the admin owner has no contract code at the pinned block
  for:
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0x63c14af322c9cd4c915454c0e7ff5ba98a23be4f'
  is: 169
  says: the admin owner account has sent 169 transactions
  for:
  - action
  - evidence-2
- id: admin-change
  call: '0x6941d1a112771fcd5e6fe7f7ebd674d495ddbf27'
  fn: changeProxyAdmin(address,address)()
  args:
  - '0x5a75a093747b72a0e14056352751edf03518031d'
  - '0x63c14af322c9cd4c915454c0e7ff5ba98a23be4f'
  from: '0x63c14af322c9cd4c915454c0e7ff5ba98a23be4f'
  is: 0x
  says: the admin owner can call changeProxyAdmin, which changes the proxy admin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-bytecode-change
  bytecode: '0x6941d1a112771fcd5e6fe7f7ebd674d495ddbf27'
  has: 8f283970
  says: the admin contract's code contains the proxy's changeAdmin selector
  for:
  - evidence-2
- id: admin-bytecode-upgrade
  bytecode: '0x6941d1a112771fcd5e6fe7f7ebd674d495ddbf27'
  has: 3659cfe6
  says: the admin contract's code contains the proxy's upgradeTo selector
  for:
  - evidence-2
- id: switch-minter
  source: '0x6030ee6cc813b2ab95d9e822699eb600e7702d92'
  file: ESW.sol
  lines:
  - 1386
  - 1393
  has: isFirstMinter = isSetFirst;
  says: switchMinter only toggles isFirstMinter between the two constant minters
  for:
  - action
  - what
- id: second-minter
  source: '0x6030ee6cc813b2ab95d9e822699eb600e7702d92'
  file: ESW.sol
  lines:
  - 1329
  - 1330
  has: address public constant secondMinter = 0x9Cf73e538acC5B2ea51396eA1a6DE505f6a68f2b;
  says: secondMinter is the other constant minter, the vesting address
  for:
  - what
- id: second-minter-code
  code: '0x9cf73e538acc5b2ea51396ea1a6de505f6a68f2b'
  is: contract
  says: secondMinter has contract code at the pinned block
  for:
  - notes
- id: is-first
  call: '0x5a75a093747b72a0e14056352751edf03518031d'
  fn: isFirstMinter()(bool)
  is: true
  says: isFirstMinter() is true at the pinned block
  for:
  - what
- id: change-block
  call: '0x5a75a093747b72a0e14056352751edf03518031d'
  fn: minterChangeBlock()(uint256)
  is: 12026178
  says: minterChangeBlock() is 12026178, before the pinned block
  for:
  - what
- id: emi-list
  call: '0x99e401f9f825822f005d68b7d903038cc601c73b'
  fn: approveTransfer(address,address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x63c14af322c9cd4c915454c0e7ff5ba98a23be4f'
  - 1
  is: true
  says: the token's list contract allows a mint to a normal recipient
  for:
  - evidence-3
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5a75a093, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-174, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ESW 0x5a75a093: mintSigned requires _recoverSigner(message, sig) == getOracle(); _recoverSigner
    calls ecrecover and getOracle() returns the constant firstMinter 0xdeb5A983... (isFirstMinter true), an account
    with no contract code at the block. The token is an EIP-1967 proxy to 0x6030ee6c...; its admin contract''s owner
    0x63c14af322C9Cd4C915454c0E7fF5Ba98a23Be4f can call changeProxyAdmin and then upgradeTo, so the key is replaceable
    only by an upgrade: moved from fixed-signer to signer-upgrade-only (PQ-17). mintSigned is live (mint limit and
    supply cap leave room). INFORMATIONAL migration notice, unfixed third-party: users submit the voucher and cannot
    make the oracle vouch if its account takes real code; an EIP-7702 delegation keeps working. The team upgrades
    to a new oracle signer before the oracle account takes real code. Refuter agreed, no objection; no corrections.'
- who: "reader-174"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintSigned compares an ecrecover result with getOracle(), which returns the constant firstMinter; only an upgrade (owner 0x63c1...be4f) can replace it, and users submit vouchers, so minting stops if the oracle takes real code (third-party)."
  claims: "36983b671a6d198cdd82276a92e1a627e2968ac3e7f32f691527f90eae32a131"
related: []
---

## What happens

mintSigned is live: it mints ESW on a voucher signed by the oracle key firstMinter, an account with no contract code. If it takes real code, EIP-8151 voids its signatures; only an upgrade can replace the key, so minting stops. Warming does not help; users submitting the voucher cannot make it vouch.

## Evidence

- mintSigned requires _recoverSigner(message, sig) == getOracle(); _recoverSigner calls ecrecover, and getOracle() returns the constant firstMinter ([source](https://etherscan.io/address/0x6030ee6cc813b2ab95d9e822699eb600e7702d92#code)).
- The token is an EIP-1967 proxy; its admin contract's owner, 0x63c14af322C9Cd4C915454c0E7fF5Ba98a23Be4f, can change the proxy admin and then upgrade it ([proxy](https://etherscan.io/address/0x5a75a093747b72a0e14056352751edf03518031d#code)).
- The oracle address has no contract code, and its mint limit and the supply cap leave room to mint ([token](https://etherscan.io/address/0x5a75a093747b72a0e14056352751edf03518031d)).

## Reviewer notes

### Mechanism

mintSigned (ESW.sol lines 1450-1472) requires recipient == msg.sender, hashes recipient, amount, nonce and this with the signed-message prefix, and requires _recoverSigner(message, sig) == getOracle() and walletNonce[msg.sender] < nonce; it calls _mintAllowed(getOracle(), recipient, amount), which enforces totalSupply + amount <= MAXIMUM_SUPPLY, subtracts from _mintLimit[getOracle()] and mints to recipient. _recoverSigner calls ecrecover (line 1086). getOracle (lines 1502-1518) returns the constants firstMinter or secondMinter by isFirstMinter and minterChangeBlock; at the block isFirstMinter() is true, minterChangeBlock() is 12026178 and getOracle() is firstMinter 0xdeb5...9de6, an address with no contract code. switchMinter(bool) only toggles between the two constants, so only an upgrade can replace the key. The proxy's implementation slot is 0x6030...2d92 and admin slot is 0x6941...bf27; the admin contract's owner 0x63c1...be4f can call changeProxyAdmin, which calls the proxy's changeAdmin, and then call upgradeTo as admin. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so firstMinter's vouchers stop working. Users call mintSigned themselves and nothing calls the signer, so users cannot make it vouch; warming it does not change the empty recovery. The amended text does not cover this contract (unfixed third-party).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: mintSigned compares the recovered address directly with getOracle() and has no contract-signature branch (ESW.sol lines 1450-1472).
- Ruled out: Setter: firstMinter and secondMinter are constants; switchMinter(bool) only toggles isFirstMinter between them and sets minterChangeBlock (ESW.sol lines 1327-1331, 1386-1393); no function writes another oracle address.
- Ruled out: Path state at block 26,438,999: getOracle() is firstMinter, which has no code; isFirstMinter() is true, minterChangeBlock() is 12026178, getMintLimit(firstMinter) and totalSupply() leave room under MAXIMUM_SUPPLY; the EmiList contract returns true from approveTransfer for a normal recipient. The path is live.
- Ruled out: Upgrade path: admin slot 0x6941...bf27 is a contract whose owner 0x63c1...be4f (no code, nonce 169) can call changeProxyAdmin (the call succeeds; code has changeAdmin selector 8f283970), then call upgradeTo (selector 3659cfe6) as admin. An upgrade can replace the key: root issue signer-upgrade-only.
- Ruled out: switchMinter alternative: secondMinter 0x9Cf7...6f2b has contract code at the block and is also vesting(), so switching does not give an externally owned key.
- Ruled out: No dossier leads: scan, use, signers, copies and dependents are empty; no transaction or replay is cited; the proxy holds 0 ETH and no priced tokens.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.

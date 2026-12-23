---
id: leftoverexchanger-b01f8f52-signer-upgrade-only
format: 2
title: Exchanger's signed orders stop if its owner account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the owner account takes real code; only a code upgrade can change the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb01f8f528702d411d24c9bb8cc0e2fff779ec013'
  name: LeftoverExchanger
  label: 'deployed by 1inch: Deployer 5'
  code: verified
  code_url: https://etherscan.io/address/0xe9f1420bf4ff6a1db45baf974c84d81bea781b58#code
  proxy_of: '0xe9f1420bf4ff6a1db45baf974c84d81bea781b58'
  copies: 1
  upgradeable: 'yes'
  admin: '0x6439568614000c5ffdcecd717b094082adc86948'
value:
  usd: 4018
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before the owner account takes real code, have the proxy's Safe upgrade it to code that trusts a new key.
evidence_level: source
checks:
- id: recover
  source: '0xe9f1420bf4ff6a1db45baf974c84d81bea781b58'
  file: contracts/LeftoverExchanger.sol
  line: 74
  has: if (ECDSA.recover(hash, signature) == _OWNER) magicValue = this.isValidSignature.selector;
  says: isValidSignature accepts a signature only when ECDSA recovers the owner
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0xe9f1420bf4ff6a1db45baf974c84d81bea781b58'
  file: contracts/LeftoverExchanger.sol
  lines:
  - 19
  - 26
  has: address private immutable _OWNER;
  says: the owner is an immutable set in the constructor
  for:
  - evidence-1
  - justification
  - what
- id: ownerconst
  bytecode: '0xe9f1420bf4ff6a1db45baf974c84d81bea781b58'
  has: 7f0000000000000000000000002d2d58933e62ed68794d3c337a4d3bc24809ceb2
  says: the implementation's code holds the owner 0x2d2d…ceb2 as a constant
  for:
  - evidence-1
  - what
- id: onlyowner
  source: '0xe9f1420bf4ff6a1db45baf974c84d81bea781b58'
  file: contracts/LeftoverExchanger.sol
  line: 30
  has: if(msg.sender != _OWNER) revert OnlyOwner();
  says: owner-only functions check the caller directly
  for:
  - whose
- id: rescue
  source: '0xe9f1420bf4ff6a1db45baf974c84d81bea781b58'
  file: contracts/BalanceManager.sol
  line: 202
  has: function rescueEther() external onlyOwner {
  says: only the owner takes out the ETH
  for:
  - whose
- id: transfer
  source: '0xe9f1420bf4ff6a1db45baf974c84d81bea781b58'
  file: contracts/BalanceManager.sol
  line: 159
  has: function transfer(IERC20 token, address to, uint256 amount) external onlyOwner {
  says: only the owner moves the tokens
  for:
  - whose
- id: sigok
  call: '0xb01f8f528702d411d24c9bb8cc0e2fff779ec013'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x8908202aa712edff9061b4ef74a4fbe762c1344b0c832a4a2b368c761869eeb4'
  - '0x4877c972b22d04e837d719a5de7708125ecd0a5867bc73378940c178bdbcfc870d7af666a7139e3e17e1feeada75e693bb9ecc771d71a78293e687aa10504a921c'
  is: '0x1626ba7e'
  says: the owner's real signature of an order hash passes through the proxy
  for:
  - evidence-1
  - what
- id: sigbad
  call: '0xb01f8f528702d411d24c9bb8cc0e2fff779ec013'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x4877c972b22d04e837d719a5de7708125ecd0a5867bc73378940c178bdbcfc870d7af666a7139e3e17e1feeada75e693bb9ecc771d71a78293e687aa10504a921c'
  is: '0x00000000'
  says: the same signature over another hash is refused, so the recovery decides
  for:
  - evidence-1
  - what
- id: impl
  storage: '0xb01f8f528702d411d24c9bb8cc0e2fff779ec013'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000e9f1420bf4ff6a1db45baf974c84d81bea781b58'
  says: the proxy runs LeftoverExchanger 0xe9f1…1b58
  for:
  - evidence-2
- id: admin
  bytecode: '0xb01f8f528702d411d24c9bb8cc0e2fff779ec013'
  has: 7f0000000000000000000000006439568614000c5ffdcecd717b094082adc86948
  says: the proxy's code holds its admin 0x6439…6948 as a constant
  for:
  - action
  - evidence-2
  - what
- id: upgrade
  selector: '0x6439568614000c5ffdcecd717b094082adc86948'
  fn: upgradeAndCall(address,address,bytes)
  says: the ProxyAdmin has upgradeAndCall, which replaces the proxy's code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paowner
  call: '0x6439568614000c5ffdcecd717b094082adc86948'
  fn: owner()(address)
  is: '0x9f8102b1bb05785bad2874f2c7b1aaea4c6d976a'
  says: the ProxyAdmin's owner is the Safe 0x9f81…976a
  for:
  - action
  - evidence-2
  - what
- id: threshold
  call: '0x9f8102b1bb05785bad2874f2c7b1aaea4c6d976a'
  fn: getThreshold()(uint256)
  is: '3'
  says: the Safe needs 3 signatures (of 4 owners)
  for:
  - action
  - evidence-2
  - what
- id: ownereoa
  code: '0x2d2d58933e62ed68794d3c337a4d3bc24809ceb2'
  is: empty
  says: the owner key's account has no code at the block
  for:
  - action
- id: ownerlive
  nonce: '0x2d2d58933e62ed68794d3c337a4d3bc24809ceb2'
  is: 4469
  says: the owner account keeps sending transactions
  for:
  - notes
- id: proxycode
  code: '0xb01f8f528702d411d24c9bb8cc0e2fff779ec013'
  is: contract
  bytes: 1167
  says: the address runs a 1,167-byte proxy, not the older source the explorer holds for it
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b01f8f52, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LeftoverExchanger proxy: isValidSignature (implementation line 74) accepts only ecrecover == immutable
    _OWNER 0x2d2d...ceb2 (no code, live), no ERC-1271; only an upgrade through the ProxyAdmin (owned by a 3-of-4
    Safe) replaces it, so signer-upgrade-only, PQ-17, INFORMATIONAL. The recovery is reachable: a read-only call
    returns 0x1626ba7e for the owner''s real signature. Refuter agreed; no correction by the reader.'
- who: "reader-22"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LeftoverExchanger proxy: isValidSignature (implementation line 74) accepts only ecrecover == immutable _OWNER 0x2d2d...ceb2 (no code, live), no ERC-1271; only an upgrade through the ProxyAdmin (own..."
  claims: "6bb6b86b310bfa49844c4d2e993dbc712f4040946e350ba8ff7c81c9eb14c4db"
related: []
---

## What happens

This exchanger accepts a signature through isValidSignature only when ECDSA recovers its owner key, fixed in its code. If that account takes real code, its signatures fail until the proxy admin, a 3-of-4 Safe, upgrades the code; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xe9f1420bf4ff6a1db45baf974c84d81bea781b58#code) compares the recovered address with an owner set in the constructor; a real owner signature passes.
- [The proxy](https://etherscan.io/address/0xb01f8f528702d411d24c9bb8cc0e2fff779ec013#code) is upgraded by a ProxyAdmin owned by a [3-of-4 Safe](https://etherscan.io/address/0x9f8102b1bb05785bad2874f2c7b1aaea4c6d976a).

## Reviewer notes

### Mechanism

The address is an OpenZeppelin 5 transparent proxy (1,167 bytes) whose EIP-1967 slot points at LeftoverExchanger 0xe9f1…1b58. isValidSignature (LeftoverExchanger.sol line 74) returns 0x1626ba7e when ECDSA.recover(hash, signature) equals _OWNER, an immutable set in the constructor (lines 19, 26) and compiled into the implementation as 0x2d2d…ceb2. No function changes it; only an upgrade of the proxy, through ProxyAdmin 0x6439…6948 (upgradeAndCall), whose owner is a Safe 1.3.0 with threshold 3 of 4 owners. Under EIP-8151 a recovery of 0x2d2d… with real code returns nothing, so every signature this contract gives (maker orders filled by a limit-order protocol, which asks isValidSignature) is refused. The owner keeps every onlyOwner function by a direct call (msg.sender check, line 30), so no funds are locked. The signed path is not closed: the owner key is a live account without code (nonce 3,410 at block 24,593,918, 4,469 at the block) and can sign new orders at any time. Dossier leads: no transaction called the address in the 90 days to the block; the last recovery on record is at block 24,593,918 (2026-03-05, transaction 0x455e2f78…633d, which carries a fillContractOrder for an order made by this address).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: unreachable recovery (as at the sibling 0x1133bda2): a read-only call through the proxy at the block with the owner's real signature of the order hash from transaction 0x455e2f78…633d returns 0x1626ba7e, and the same signature over another hash returns 0x00000000.
- Ruled out: a stored, rotatable key: _OWNER is immutable and no setter exists in the implementation; the old verified source at the proxy address (an Ownable version with destroy) is not the code that runs there, which is the proxy (code check).
- Ruled out: a fixed signer with no upgrade: the proxy's admin, held as an immutable in its code and in the EIP-1967 admin slot, is a ProxyAdmin with upgradeAndCall owned by a 3-of-4 Safe.
- Ruled out: a direct path for the same act: the owner can move the funds by direct calls, but an order filled by a third party needs the contract's ERC-1271 answer.
- Ruled out: breaks by itself: the recovery runs through the library with all gas forwarded; the dossier lists no replays and no fixed gas constant.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

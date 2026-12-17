---
id: optionsv1reserve-92210d7a-signed-shortcut-lost
format: 2
title: OptionsV1Reserve holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder who moves its account to real code loses permit; calling approve from the account still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x92210d7a8022d277d760d41d7d860044eaebf134'
  name: OptionsV1Reserve
  code: verified
  code_url: https://etherscan.io/address/0x92210d7a8022d277d760d41d7d860044eaebf134#code
  copies: 3
  family: cfea748d7ca53171e1490d94390fc197
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call approve directly from their account once it takes real code; permit stops working.
evidence_level: source
checks:
- id: token-name
  source: '0x92210d7a8022d277d760d41d7d860044eaebf134'
  file: OptionsV1Reserve.sol
  line: 1700
  has: string public constant name = "OptionsV1Reserve";
  says: the token's name is OptionsV1Reserve
  for:
  - what
- id: deposit
  source: '0x92210d7a8022d277d760d41d7d860044eaebf134'
  file: OptionsV1Reserve.sol
  line: 1873
  has: IERC20(RESERVE).transferFrom(msg.sender, address(this), amount);
  says: deposit takes the reserve token from the depositor
  for:
  - what
- id: mint-shares
  source: '0x92210d7a8022d277d760d41d7d860044eaebf134'
  file: OptionsV1Reserve.sol
  line: 1880
  has: _mint(msg.sender, _shares);
  says: deposit mints shares to the depositor
  for:
  - what
- id: option-fn
  source: '0x92210d7a8022d277d760d41d7d860044eaebf134'
  file: OptionsV1Reserve.sol
  line: 1975
  has: function createOption(address payment, address token, uint amount, uint st, uint t, uint optionType, uint
    maxFee) public {
  says: the contract creates options
  for:
  - what
- id: permit-fn
  selector: '0x92210d7a8022d277d760d41d7d860044eaebf134'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x92210d7a8022d277d760d41d7d860044eaebf134'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve function
  for:
  - evidence-2
  - what
- id: recover
  source: '0x92210d7a8022d277d760d41d7d860044eaebf134'
  file: OptionsV1Reserve.sol
  line: 2046
  has: address signatory = ecrecover(digest, v, r, s);
  says: permit recovers the signer from the EIP-712 digest with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-check
  source: '0x92210d7a8022d277d760d41d7d860044eaebf134'
  file: OptionsV1Reserve.sol
  line: 2048
  has: 'require(signatory == owner, "::permit: unauthorized");'
  says: permit requires the recovered address to equal the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: set-allowance
  source: '0x92210d7a8022d277d760d41d7d860044eaebf134'
  file: OptionsV1Reserve.sol
  lines:
  - 2049
  - 2051
  has: allowances[owner][spender] = amount;
  says: after the deadline check permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: approve
  source: '0x92210d7a8022d277d760d41d7d860044eaebf134'
  file: OptionsV1Reserve.sol
  lines:
  - 2025
  - 2026
  has: allowances[msg.sender][spender] = amount;
  says: approve sets the caller's allowance for the spender with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x92210d7a8022d277d760d41d7d860044eaebf134'
  has: 1626ba7e
  absent: true
  says: the deployed code has no ERC-1271 isValidSignature selector
  for:
  - evidence-3
  - what
- id: no-1271-legacy
  bytecode: '0x92210d7a8022d277d760d41d7d860044eaebf134'
  has: 20c13b0b
  absent: true
  says: the deployed code has no legacy isValidSignature selector
  for:
  - evidence-3
  - what
- id: supply
  call: '0x92210d7a8022d277d760d41d7d860044eaebf134'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - what
- id: reserves
  call: '0x92210d7a8022d277d760d41d7d860044eaebf134'
  fn: reserves()(uint256)
  is: '0'
  says: the address holds no reserve token at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x92210d7a8022d277d760d41d7d860044eaebf134'
  is: '0'
  says: the address holds no ETH at the block
  for:
  - what
- id: options
  call: '0x92210d7a8022d277d760d41d7d860044eaebf134'
  fn: count()(uint256)
  is: '0'
  says: no option has been created at the block
  for:
  - notes
- id: no-proxy
  storage: '0x92210d7a8022d277d760d41d7d860044eaebf134'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: no-upgrade
  selector: '0x92210d7a8022d277d760d41d7d860044eaebf134'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: transfer-from
  source: '0x92210d7a8022d277d760d41d7d860044eaebf134'
  file: OptionsV1Reserve.sol
  lines:
  - 2083
  - 2094
  has: uint spenderAllowance = allowances[src][spender];
  says: transferFrom spends the allowance set by permit or approve
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-92210d7a, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-154, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OptionsV1Reserve permit is the only signature check; approve works directly; re-rated PQ-19 INFORMATIONAL
    with a new card.'
- who: "reader-154"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, DeepSeek: permit is the only signature check; approve sets the same allowance directly; no ERC-1271 path; state at block read."
  claims: "83355c180b98761cda359a8739bec43e163a4d5877d598f88727d79801c70a12"
related: []
---

## What happens

OptionsV1Reserve is the share token of an options reserve. A holder can approve a spender with an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. At this block no shares exist and it holds no ETH or reserve token.

## Evidence

- [permit](https://etherscan.io/address/0x92210d7a8022d277d760d41d7d860044eaebf134#code) sets an allowance only when the ECDSA-recovered address equals the owner named in the call.
- [approve](https://etherscan.io/address/0x92210d7a8022d277d760d41d7d860044eaebf134#code) sets the same allowance for the caller with no signature.
- [The contract](https://etherscan.io/address/0x92210d7a8022d277d760d41d7d860044eaebf134#code) has no ERC-1271 signature check.

## Reviewer notes

### Mechanism

permit (lines 2042-2054) builds the EIP-712 domain separator from name, chainid and address(this), the struct hash over owner, spender, amount, nonces[owner]++ and deadline, and the digest; it recovers the signer with ecrecover (line 2046), requires a non-zero result equal to owner (lines 2047-2048) and now <= deadline (line 2049), then writes allowances[owner][spender] = amount (line 2051). There is no ERC-1271 path: no isValidSignature selector exists in the deployed code. approve (lines 2025-2030) writes allowances[msg.sender][spender] = amount with no signature, and transferFrom (lines 2083-2096) spends either allowance. Under EIP-8151 ecrecover returns nothing for an account with real code, so permit reverts for that holder while approve keeps working; an EIP-7702 delegation still recovers. ecrecover appears only in permit (line 2046). At the block totalSupply is 0, reserves() is 0, count() is 0, the address holds no ETH, and the OptionsV1Contracts NFT it deployed (0x21088aa56c41e821dd0b890b652fce4e192c37c2) has totalSupply 0. The code has no upgrade function.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for owners with real code: permit has none (lines 2042-2054), and the deployed bytecode has neither the final 0x1626ba7e nor the legacy 0x20c13b0b isValidSignature selector.
- Ruled out: a fixed gas amount before ecrecover: the source calls Solidity's ecrecover builtin (line 2046), and every STATICCALL in the deployed bytecode forwards GAS, so nothing breaks with nobody migrating.
- Ruled out: a signature another party already relied on: permit is checked and used in the same call that sets the allowance, so this is a migration notice, not a re-checked signature.
- Ruled out: an upgrade path: the code has no upgradeTo selector.
- Ruled out: a transaction failing on its sender's gas limit: the row records no transactions calling this address in 90 days and the dossier lists no replays.
- Ruled out: the OptionsV1Contracts NFT this address deployed at 0x21088aa56c41e821dd0b890b652fce4e192c37c2: its approve takes no signature, and it is a separate contract from this card's address.
- Ruled out: other addresses running the same code: the row's family lists three addresses; this card reads this address's own state alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

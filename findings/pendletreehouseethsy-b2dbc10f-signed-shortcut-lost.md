---
id: pendletreehouseethsy-b2dbc10f-signed-shortcut-lost
format: 2
title: SY Treehouse ETH holders lose permit when their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder whose account takes real code loses permit; a direct approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb2dbc10f4fa6113ac75eea254806f6a2aa4bf20b'
  name: PendleTreeHouseETHSY
  code: verified
  code_url: https://etherscan.io/address/0x37db381b273f865ecd3ae11948ea2e788ec0c7c3#code
  proxy_of: '0x37db381b273f865ecd3ae11948ea2e788ec0c7c3'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that a permit signature stops working once their account takes real code, and that a direct
  approve still sets the allowance.
evidence_level: source
checks:
- id: name
  call: '0xb2dbc10f4fa6113ac75eea254806f6a2aa4bf20b'
  fn: name()(string)
  is: SY Treehouse ETH
  says: the token at this address is named SY Treehouse ETH
  for:
  - what
- id: supply
  call: '0xb2dbc10f4fa6113ac75eea254806f6a2aa4bf20b'
  fn: totalSupply()(uint256)
  is: 54539822986191441773
  says: 54.54 shares are outstanding at this address
  for:
  - evidence-3
  - what
- id: teth
  call: '0xd11c452fc99cf405034ee446803b6f6c1f6d5ed8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb2dbc10f4fa6113ac75eea254806f6a2aa4bf20b'
  is: 54539822986191441773
  says: the proxy holds 54.54 tETH, the yield token it takes deposits in
  for:
  - what
- id: paused
  call: '0xb2dbc10f4fa6113ac75eea254806f6a2aa4bf20b'
  fn: paused()(bool)
  is: false
  says: transfers are not paused at the block
  for:
  - notes
- id: impl-slot
  storage: '0xb2dbc10f4fa6113ac75eea254806f6a2aa4bf20b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x37db381b273f865ecd3ae11948ea2e788ec0c7c3'
  says: the EIP-1967 implementation slot names 0x37db381b273f865ecd3ae11948ea2e788ec0c7c3
  for:
  - notes
- id: admin-slot
  storage: '0xb2dbc10f4fa6113ac75eea254806f6a2aa4bf20b'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
  says: the EIP-1967 admin slot names 0xa28c08f165116587d4f3e708743b4dee155c5e64
  for:
  - notes
- id: admin-owner
  call: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
  fn: owner()(address)
  is: '0x8119EC16F0573B7dAc7C0CB94EB504FB32456ee1'
  says: the proxy admin is a contract whose owner is 0x8119EC16F0573B7dAc7C0CB94EB504FB32456ee1
  for:
  - notes
- id: impl-unused
  call: '0x37db381b273f865ecd3ae11948ea2e788ec0c7c3'
  fn: totalSupply()(uint256)
  is: 0
  says: 'the implementation itself holds no state: its totalSupply is zero'
  for:
  - notes
- id: impl-owner
  call: '0x37db381b273f865ecd3ae11948ea2e788ec0c7c3'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'the implementation was never initialized: its owner is zero'
  for:
  - notes
- id: permit-sel
  selector: '0x37db381b273f865ecd3ae11948ea2e788ec0c7c3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation's code carries permit
  for:
  - what
- id: approve-sel
  selector: '0x37db381b273f865ecd3ae11948ea2e788ec0c7c3'
  fn: approve(address,uint256)
  says: the implementation's code carries approve
  for:
  - notes
- id: permit-src
  source: '0x37db381b273f865ecd3ae11948ea2e788ec0c7c3'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 51
  - 54
  has: 'address signer = ECDSA.recover(hash, v, r, s); require(signer == owner, "ERC20Permit: invalid signature");
    _approve(owner, spender, value);'
  says: permit recovers the signer with ECDSA, requires it to be the holder, and sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0x37db381b273f865ecd3ae11948ea2e788ec0c7c3'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 146
  has: function approve(address spender, uint256 amount) external virtual override returns (bool) { address owner
    = _msgSender(); _approve(owner, spender, amount);
  says: approve sets the caller's own allowance and takes no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ecdsa-src
  source: '0x37db381b273f865ecd3ae11948ea2e788ec0c7c3'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 141
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
  says: 'an empty recovery is an error: the library never accepts it as a signer'
  for:
  - notes
- id: ecdsa-revert
  source: '0x37db381b273f865ecd3ae11948ea2e788ec0c7c3'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: an empty recovery reverts, so permit cannot fall back to accepting it
  for:
  - notes
- id: no-1271
  bytecode: '0x37db381b273f865ecd3ae11948ea2e788ec0c7c3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so a holder's account is never asked
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x37db381b273f865ecd3ae11948ea2e788ec0c7c3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector either
  for:
  - evidence-1
- id: permit-ok
  call: '0xb2dbc10f4fa6113ac75eea254806f6a2aa4bf20b'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001c81ef1458c53bb6eec84f9d1ad02d9860577d9f1a1a8d2439e27111c6a631a9c35e1ba0fbbddae93bcbbe894192993e3183f1966635f73a9ee40b766f34339f94'
  is: 0x
  says: a permit whose signature is the named account's own is accepted here today
  for:
  - evidence-2
  - what
- id: permit-nonce
  call: '0xb2dbc10f4fa6113ac75eea254806f6a2aa4bf20b'
  fn: nonces(address)(uint256)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: 0
  says: the signing account's permit nonce is zero, which is the nonce the accepted permit carries
  for:
  - evidence-2
- id: permit-foreign
  call: '0xb2dbc10f4fa6113ac75eea254806f6a2aa4bf20b'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a permit whose signature is not the named holder's is refused
  for:
  - evidence-2
  - what
- id: approve
  call: '0xb2dbc10f4fa6113ac75eea254806f6a2aa4bf20b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - 1
  from: '0x000000000000000000000000000000000000dEaD'
  is: true
  says: approve from an address with no signature sets that caller's allowance and returns true
  for:
  - action
  - evidence-3
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - what
- id: deposit-src
  source: '0x37db381b273f865ecd3ae11948ea2e788ec0c7c3'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 55
  has: _transferIn(tokenIn, msg.sender, amountTokenToDeposit);
  says: deposit takes the tokens from the caller, with no signature
  for:
  - notes
- id: redeem-src
  source: '0x37db381b273f865ecd3ae11948ea2e788ec0c7c3'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 80
  has: _burn(msg.sender, amountSharesToRedeem);
  says: redeem burns the caller's own shares, with no signature
  for:
  - notes
- id: holder-1-bal
  call: '0xb2dbc10f4fa6113ac75eea254806f6a2aa4bf20b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x06c055753e37356b463813a288b2b0931b024dd4'
  is: 22706513142641361026
  says: one contract holds 22.71 of the shares
  for:
  - notes
- id: holder-1-name
  call: '0x06c055753e37356b463813a288b2b0931b024dd4'
  fn: name()(string)
  is: YT Treehouse ETH 29MAY2025
  says: that holder is the contract named YT Treehouse ETH 29MAY2025
  for:
  - notes
- id: holder-2-bal
  call: '0xb2dbc10f4fa6113ac75eea254806f6a2aa4bf20b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8ccaec55fee95e7edb6cf334182999c611b36db6'
  is: 27678410343247678393
  says: another contract holds 27.68 of the shares
  for:
  - notes
- id: holder-2-name
  call: '0x8ccaec55fee95e7edb6cf334182999c611b36db6'
  fn: name()(string)
  is: YT Treehouse ETH 8JAN2026
  says: that holder is the contract named YT Treehouse ETH 8JAN2026
  for:
  - notes
- id: holder-3-bal
  call: '0xb2dbc10f4fa6113ac75eea254806f6a2aa4bf20b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8270400d528c34e1596ef367eedec99080a1b592'
  is: 202556770648022194
  says: a smaller account holds 0.20 of the shares
  for:
  - notes
- id: holder-4-bal
  call: '0xb2dbc10f4fa6113ac75eea254806f6a2aa4bf20b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x46f3ffe05e9e93ecee7a792fe9035c03b8fef95a'
  is: 588272104683441775
  says: a smaller account holds 0.59 of the shares
  for:
  - notes
- id: holder-5-bal
  call: '0xb2dbc10f4fa6113ac75eea254806f6a2aa4bf20b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x94e6d3066c0f0fd8191a090ef83275e2ce91e94e'
  is: 351772147704044896
  says: a smaller account holds 0.35 of the shares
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
- who: r-b2dbc10f, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: author a-b2dbc10f + refuter r-b2dbc10f agree: proxy in use of Pendle SY Treehouse ETH; permit is
    ECDSA-only, approve is the twin, most shares held by non-signing contracts'
- who: "reader-63"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999: the proxy runs the Pendle SY code, permit is ECDSA-only with approve as the signature-free twin, and most shares sit with contracts that cannot sign, so the card is a migration notice and nothing is locked."
  claims: "7c8476dd5e3f3c176a29b63beaa0640a38b316c84cfee35d5158c18395e8d578"
related: []
---

## What happens

SY Treehouse ETH is a share token: 54.54 shares outstanding, and it holds 54.54 tETH. A holder can approve a spender by ECDSA permit instead of a transaction. A holder whose account takes real code loses permit; a direct approve still works. An EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x37db381b273f865ecd3ae11948ea2e788ec0c7c3#code) recovers the signer with ECDSA and requires it to be the holder; the code never asks the holder's account.
- [A permit](https://etherscan.io/address/0xb2dbc10f4fa6113ac75eea254806f6a2aa4bf20b#writeContract) signed by the account it names is accepted; one naming another account is refused.
- [approve](https://etherscan.io/address/0x37db381b273f865ecd3ae11948ea2e788ec0c7c3#code) sets the caller's own allowance with no signature; 54.54 shares are outstanding.

## Reviewer notes

### Mechanism

SY Treehouse ETH runs behind an EIP-1967 proxy at this address: the implementation slot names 0x37db381b273f865ecd3ae11948ea2e788ec0c7c3, and the implementation's own storage is empty (totalSupply() and owner() are zero), so all state is the proxy's. PendleERC20PermitUpg.permit (lines 36-54) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer with OpenZeppelin's ECDSA.recover (line 51) and requires signer == owner (line 52) before _approve(owner, spender, value) (line 54). OpenZeppelin's ECDSA 4.9 returns address(0) when ecrecover returns nothing and then reverts (lines 139-141 and 27): under EIP-8151 an account with real code is not recovered, and nothing in permit asks the holder's account (neither ERC-1271 selector is in the code). approve (PendleERC20Upg.sol, line 144) calls _approve(_msgSender(), spender, amount) (line 146) with no signature. The proxy is upgradeable: the admin slot names ProxyAdmin 0xa28c08f165116587d4f3e708743b4dee155c5e64, whose owner is 0x8119EC16F0573B7dAc7C0CB94EB504FB32456ee1; the notice does not depend on an upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's code, and permit has no branch that asks the holder's account.
- Ruled out: a second signed function left out of this card: the only signature recovery in the contract's own source is permit's; deposit takes the tokens from msg.sender (SYBaseUpg.sol, line 55) and redeem burns msg.sender's shares (line 80), with no signature.
- Ruled out: an address not in use: totalSupply() at the proxy is 54.54 shares and the proxy holds the same 54.54 tETH; the implementation's own totalSupply() is zero, so the state lives here.
- Ruled out: who holds the shares: two contracts, named 'YT Treehouse ETH 29MAY2025' and 'YT Treehouse ETH 8JAN2026', hold 22.71 and 27.68 of the 54.54 shares; three other accounts hold 0.20, 0.59 and 0.35, and the rest (about 3.0 shares) is in accounts a narrow log read did not name. Contract accounts cannot produce an ECDSA signature, so permit concerns the key-holding accounts.
- Ruled out: a replay or trace that shows the break: the dossier holds no replay for this address, so nothing rests on one; the effect is the spec's (eip) applied to the source.
- Ruled out: a rated break: the direct approve path stays open for every holder, so nothing is locked and the finding is a notice.
- Ruled out: a gas amount fixed in the code: permit reaches ecrecover through the compiler's own call (ECDSA.sol, line 139), not an assembly call with a stipend, so the recovery gets the gas the transaction leaves; nothing here fails at activation with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

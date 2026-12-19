---
id: xusdoftupgradeable-bdf78440-signed-shortcut-lost
format: 2
title: MegaUSD holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its own account to real code, and approve still sets the same
  allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbdf784409e698632d20833c663474c34eb7c4fb1'
  name: xUSDOFTUpgradeable
  code: verified
  code_url: https://etherscan.io/address/0xa0d98faf19b970ca97bb36f9bae2aa68040bd3ef#code
  proxy_of: '0xa0d98faf19b970ca97bb36f9bae2aa68040bd3ef'
  copies: 1
  upgradeable: 'yes'
  admin: '0x954f9b8e90a951b28867a76e5d00ad745c04e5dc'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops working once their account takes real code, and approve still works; a delegation
  keeps it.
evidence_level: source
checks:
- id: permit-recover
  source: '0xa0d98faf19b970ca97bb36f9bae2aa68040bd3ef'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 47
  - 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the holder's EIP-712 permit signature with ECDSA and reverts unless it recovers the holder
    named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0xa0d98faf19b970ca97bb36f9bae2aa68040bd3ef'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance from msg.sender, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover-plain
  source: '0xa0d98faf19b970ca97bb36f9bae2aa68040bd3ef'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover precompile call, with no fixed gas amount
  for:
  - notes
- id: upgrade-auth
  source: '0xa0d98faf19b970ca97bb36f9bae2aa68040bd3ef'
  file: src/oft/xUSDOFTUpgradeable.sol
  line: 373
  has: function _authorizeUpgrade(address newImplementation) internal virtual override onlyOwner {}
  says: only the owner can authorize an upgrade of the token
  for:
  - notes
- id: init-disabled
  source: '0xa0d98faf19b970ca97bb36f9bae2aa68040bd3ef'
  file: src/oft/xUSDOFTUpgradeable.sol
  lines:
  - 76
  - 77
  has: _disableInitializers();
  says: the implementation's constructor disables its initializers, so it is not usable on its own
  for:
  - notes
- id: token-name
  call: '0xbdf784409e698632d20833c663474c34eb7c4fb1'
  fn: name()(string)
  is: MegaUSD
  says: the token's name is MegaUSD
  for:
  - what
- id: token-symbol
  call: '0xbdf784409e698632d20833c663474c34eb7c4fb1'
  fn: symbol()(string)
  is: USDM
  says: the token's symbol is USDM
  for:
  - what
- id: token-decimals
  call: '0xbdf784409e698632d20833c663474c34eb7c4fb1'
  fn: decimals()(uint8)
  is: 18
  says: the token has 18 decimals
  for:
  - evidence-3
  - what
- id: supply
  call: '0xbdf784409e698632d20833c663474c34eb7c4fb1'
  fn: totalSupply()(uint256)
  is: '144635639463000000000'
  says: 144.635639463 USDM exist at the block
  for:
  - evidence-3
  - what
- id: self-balance
  call: '0xbdf784409e698632d20833c663474c34eb7c4fb1'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbdf784409e698632d20833c663474c34eb7c4fb1'
  is: '0'
  says: the token contract holds none of its own token
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbdf784409e698632d20833c663474c34eb7c4fb1'
  is: '0'
  says: the token contract holds no ETH
  for:
  - notes
- id: owner
  call: '0xbdf784409e698632d20833c663474c34eb7c4fb1'
  fn: owner()(address)
  is: '0x954f9b8e90a951b28867a76e5d00ad745c04e5dc'
  says: the token's owner, which can upgrade it and set its roles, is 0x954f9b8e90a951b28867a76e5d00ad745c04e5dc
  for:
  - whose
- id: pending-owner
  call: '0xbdf784409e698632d20833c663474c34eb7c4fb1'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no ownership transfer is pending in the two-step owner setup
  for:
  - notes
- id: admin-balance
  call: '0xbdf784409e698632d20833c663474c34eb7c4fb1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x954f9b8E90a951B28867a76E5d00AD745C04E5dc'
  is: '0'
  says: the owner account holds none of the token
  for:
  - whose
- id: holder-1-balance
  call: '0xbdf784409e698632d20833c663474c34eb7c4fb1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x66BAfa19075cdB54A8e574F9C6c9048b413A067C'
  is: '100000000000000000000'
  says: an account holds 100 USDM
  for:
  - evidence-3
  - what
  - whose
- id: holder-2-balance
  call: '0xbdf784409e698632d20833c663474c34eb7c4fb1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3Aa3Fd1B762CaC519D405297CE630beD30430b00'
  is: '32423177123000000000'
  says: an account holds 32.423177123 USDM
  for:
  - evidence-3
  - what
  - whose
- id: holder-3-balance
  call: '0xbdf784409e698632d20833c663474c34eb7c4fb1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x761a5777031cf6cea24F6e51F620636e28b3d6b2'
  is: '7410193260000000000'
  says: an account holds 7.41019326 USDM
  for:
  - evidence-3
  - what
  - whose
- id: holder-4-balance
  call: '0xbdf784409e698632d20833c663474c34eb7c4fb1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8e53838e498c74120279ab8b636DA1cAB23772a0'
  is: '4802269080000000000'
  says: an account holds 4.80226908 USDM
  for:
  - evidence-3
  - what
  - whose
- id: holder-1-nonce
  call: '0xbdf784409e698632d20833c663474c34eb7c4fb1'
  fn: nonces(address)(uint256)
  args:
  - '0x66BAfa19075cdB54A8e574F9C6c9048b413A067C'
  is: 0
  says: this holder has never used permit
  for:
  - notes
- id: holder-2-nonce
  call: '0xbdf784409e698632d20833c663474c34eb7c4fb1'
  fn: nonces(address)(uint256)
  args:
  - '0x3Aa3Fd1B762CaC519D405297CE630beD30430b00'
  is: 0
  says: this holder has never used permit
  for:
  - notes
- id: holder-3-nonce
  call: '0xbdf784409e698632d20833c663474c34eb7c4fb1'
  fn: nonces(address)(uint256)
  args:
  - '0x761a5777031cf6cea24F6e51F620636e28b3d6b2'
  is: 0
  says: this holder has never used permit
  for:
  - notes
- id: holder-4-nonce
  call: '0xbdf784409e698632d20833c663474c34eb7c4fb1'
  fn: nonces(address)(uint256)
  args:
  - '0x8e53838e498c74120279ab8b636DA1cAB23772a0'
  is: 0
  says: this holder has never used permit
  for:
  - notes
- id: code-holder-1
  code: '0x66bafa19075cdb54a8e574f9c6c9048b413a067c'
  is: empty
  says: this holder's account has no code
  for:
  - whose
- id: code-holder-2
  code: '0x3aa3fd1b762cac519d405297ce630bed30430b00'
  is: empty
  says: this holder's account has no code
  for:
  - whose
- id: code-holder-3-delegated
  code: '0x761a5777031cf6cea24f6e51f620636e28b3d6b2'
  is: delegation
  target: '0x490aac77c960b0569c8e446ac7e12490bd44ca1d'
  says: this holder's account is an EIP-7702 delegation to 0x490aac77c960b0569c8e446ac7e12490bd44ca1d
  for:
  - evidence-3
  - whose
- id: code-holder-4
  code: '0x8e53838e498c74120279ab8b636da1cab23772a0'
  is: empty
  says: this holder's account has no code
  for:
  - whose
- id: code-owner
  code: '0x954f9b8e90a951b28867a76e5d00ad745c04e5dc'
  is: contract
  says: the owner account is a contract
  for:
  - notes
- id: no-1271-final
  selector: '0xa0d98faf19b970ca97bb36f9bae2aa68040bd3ef'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271's final interface
  for:
  - what
- id: no-1271-legacy
  selector: '0xa0d98faf19b970ca97bb36f9bae2aa68040bd3ef'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: oft-send-burns
  source: '0xa0d98faf19b970ca97bb36f9bae2aa68040bd3ef'
  file: lib/devtools/packages/oft-evm-upgradeable/contracts/oft/OFTUpgradeable.sol
  lines:
  - 66
  - 78
  has: _burn(_from, amountSentLD);
  says: a cross-chain send burns the tokens from the sender's balance, it does not move them into this contract
  for:
  - notes
- id: oft-receive-mints
  source: '0xa0d98faf19b970ca97bb36f9bae2aa68040bd3ef'
  file: lib/devtools/packages/oft-evm-upgradeable/contracts/oft/OFTUpgradeable.sol
  lines:
  - 87
  - 95
  has: _mint(_to, _amountLD);
  says: a cross-chain receive mints the tokens to the recipient, it does not release them from this contract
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
- who: r-bdf78440, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MegaUSD (USDM): live ERC-1967 proxy of the verified xUSDOFTUpgradeable LayerZero OFT 0xa0d98faf (the
    row''s ''account that runs the locked implementation 0xa0d98faf and holds the most''). Its only signature check
    is ERC-2612 permit, which recovers the holder with plain ecrecover and requires the holder named in the call;
    approve is the direct ungated path and no ERC-1271 selector is in the code. A holder whose account takes real
    code loses only permit; an EIP-7702 delegation keeps recovering, and one of the four holders already runs one.
    The whole supply (144.64 USDM at 18 decimals) sits with four accounts and the contract holds no ETH and none
    of its own token, so whose is users. A migration notice: PQ-19, INFORMATIONAL, liveness. Fix: tell holders that
    permit stops once their account takes real code and approve keeps working. Refuter agreed on every part (24
    checks re-run); no corrections.'
- who: "reader-81"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the proxy's implementation slot reads the verified OFT whose permit recovers the holder with plain ecrecover, no ERC-1271 selector exists, approve is the direct path, and the whole 144.64 USDM supply sits with four holders (one already an EIP-7702 delegation that keeps permit)."
  claims: "505c52fff07c1bac052f6d3e09fe5d115e8a292d3d8a5a864ec32283bbaad94e"
related: []
---

## What happens

The MegaUSD token sets an allowance when the holder calls approve, or when a permit signature recovers the holder. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Its 144.64 USDM is held by four accounts.

## Evidence

- [permit](https://etherscan.io/address/0xa0d98faf19b970ca97bb36f9bae2aa68040bd3ef#code) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0xa0d98faf19b970ca97bb36f9bae2aa68040bd3ef#code) sets the caller's own allowance directly, with no signature.
- [The token](https://etherscan.io/address/0xbdf784409e698632d20833c663474c34eb7c4fb1#readContract) has 144.64 USDM, all of it held by four accounts; one runs its account as an EIP-7702 delegation.

## Reviewer notes

### Mechanism

0xbdf784409e698632d20833c663474c34eb7c4fb1 is an ERC-1967 proxy of xUSDOFTUpgradeable (0xa0d98faf19b970ca97bb36f9bae2aa68040bd3ef), an upgradeable LayerZero OFT of MegaUSD (USDM, 18 decimals). The only signature check in the source is permit (ERC20PermitUpgradeable.sol lines 47-70): it checks the deadline, hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSA.recover, a plain ecrecover call with all remaining gas (ECDSA.sol line 148), reverts unless it recovers the holder named in the call, and sets that holder's allowance. approve (ERC20Upgradeable.sol lines 143-147) sets the caller's own allowance from msg.sender with no signature, so a holder whose account takes real code loses permit and keeps the same allowance by a direct call; an account behind an EIP-7702 delegation is still recovered and keeps permit. There is no ERC-1271 branch, and neither isValidSignature selector appears in the runtime code. At block 26,438,999 the owner is 0x954f9b8E90a951B28867a76E5d00AD745C04E5dc, a contract account, with no pending owner; it can upgrade the token and set minters, blacklisters and rate limits. The supply is 144.635639463 USDM, held by four accounts (100, 32.423177123, 7.41019326 and 4.80226908 USDM); one of them already runs as an EIP-7702 delegation. All four permit nonces are zero, so permit has never been used. The contract holds no ETH and none of its own token; a cross-chain send burns and a receive mints, so it escrows nothing.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: the verified source recovers only in permit, and neither isValidSignature selector appears in the implementation's runtime code.
- Ruled out: a second signed path: permit is the only recovery in the source; mint, burnFrom, the blacklist, the rate limits and the owner settings act on msg.sender or on the owner, not on a signature.
- Ruled out: a fixed gas amount for the recovery: the permit path reaches the precompile through the library's plain ecrecover call, which runs with all remaining gas, so the change does not fail the call for every sender.
- Ruled out: an owner-side signature loss: the token stores no signing key; every role (owner, minters, blacklisters) is checked against msg.sender, and the owner at the block is a contract account.
- Ruled out: value locked in this contract: it holds no ETH and none of its own token at the block, and a cross-chain send burns while a receive mints, so nothing is escrowed here.
- Ruled out: a replayed failing transaction to cite: the study's tables hold no replay for this address; the notice is judged from the verified source and the state reads above.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.

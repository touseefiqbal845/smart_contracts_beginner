use anchor_lang::prelude::*;
use anchor_spl::token::{self, Mint, TokenAccount, Token, MintTo, Burn, Transfer};

declare_id!("BridgeProgram1111111111111111111111111111111");

#[program]
pub mod cross_chain_bridge {
    use super::*;

    pub fn lock(ctx: Context<Lock>, amount: u64) -> Result<()> {
        let cpi_accounts = Transfer {
            from: ctx.accounts.user_token.to_account_info(),
            to: ctx.accounts.vault.to_account_info(),
            authority: ctx.accounts.user.to_account_info(),
        };
        token::transfer(ctx.accounts.into_transfer_context(), amount)?;
        Ok(())
    }

    pub fn mint_wrapped(ctx: Context<MintWrapped>, amount: u64) -> Result<()> {
        token::mint_to(
            ctx.accounts.into_mint_to_context(),
            amount,
        )?;
        Ok(())
    }

    pub fn burn_wrapped(ctx: Context<BurnWrapped>, amount: u64) -> Result<()> {
        token::burn(ctx.accounts.into_burn_context(), amount)?;
        // Optionally, transfer original tokens back to user
        Ok(())
    }
}

// Contexts for Anchor
#[derive(Accounts)]
pub struct Lock<'info> {
    #[account(mut)]
    pub user: Signer<'info>,
    #[account(mut)]
    pub user_token: Account<'info, TokenAccount>,
    #[account(mut)]
    pub vault: Account<'info, TokenAccount>,
    pub token_program: Program<'info, Token>,
}

#[derive(Accounts)]
pub struct MintWrapped<'info> {
    #[account(mut)]
    pub mint: Account<'info, Mint>,
    #[account(mut)]
    pub recipient: Account<'info, TokenAccount>,
    pub authority: Signer<'info>,
    pub token_program: Program<'info, Token>,
}

#[derive(Accounts)]
pub struct BurnWrapped<'info> {
    #[account(mut)]
    pub mint: Account<'info, Mint>,
    #[account(mut)]
    pub user_token: Account<'info, TokenAccount>,
    pub authority: Signer<'info>,
    pub token_program: Program<'info, Token>,
}

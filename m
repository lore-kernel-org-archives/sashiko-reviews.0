Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798632467;
	b=s44hwKxKV6PpVvm1Qoti+xDisHPHOZgl8LeqfRzV+0fPoc7KfNUMhgKVh8H84J2QHHax
	 2RTuUFvqS+Sg/iBcO7c3hYQCtJ52ggencGtjwE5LxjScSrsKuO8uQTN0creaBZlBJjurU
	 cdnezUEdcOBgP0Pt7OFcCGjA9mXrPu5ZrpUcL1m7oiUN9eO/UF3kK6HIvLIC5gywsSZMK
	 oBNntdR9qX/I5yfUkgEuPaqppO7MVJ00V3yWlx86jzg6sjHBVVOZiEe91Ciig6QSWrKMy
	 UnI31rw82FH/HrsNvOpfdpu9TuiKAif+8emY/07yxzlzH92ICZmEVnKvmuSGKkV2cZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Inn7wAI4099S90cJ55UH3DHvC1EHVfctpsg42FnQOl4=;
	b=M12WHmbEEfiANUEAUYl5iMZBY5uX6/wREWeIGeaPk2PybYN0KMFokHdVyyGMldEMZ/TC
	 cjx6a6y5ubKTxZmFlt2iyLoP0uhHrzix91ltQzQL9DvExjX5qXYUujtkcsWuTq7FccH2L
	 iz2AvZWJPrjYIJC9+1h/GVEg0sheroywlMfB7VXNg0jxJd0vUXw/jWbklMPB/pqUA6P7v
	 sfBSvX/xj/XKVj8PaN1kJ/YH9VIytzlMFiD0w/WFU3jI1NYEhbHxmhLreEMZmfUvh3OdO
	 w/WxeoYrbuQ2SgEhYyfGbLPmwNbBpv+0AFMERyH13PhpHEdHnxxuMyTqxr3LX9t1Vcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="juE/dZhe";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE6D6606A335
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 12:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE6D6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=juE/dZhe
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3c29300ebadso57036891fa.3
        for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 04:07:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798632465; cv=none;
        d=google.com; s=arc-20260327;
        b=OByX/2bU3kKUPBcrJNix2veNY+nyUrf7bT5llt5kYkjK3hbR/PVEIH1/Lgted0nyMC
         +/XOW6daeiEJnO1kEKMCd4okSaJQPWg1UgAA6HsggUuBZC9Q0Kg4yOfkODOPv553j2wy
         q2K6EtjNV2LqoRAb3BS9Am9MGgcd8qVcqm3sr5+r8xY9wTwvunGK+1BK9JLs7mjMK7Xg
         3DEAA/t744CaVINYGufpkqZvPpcvYRf85lxd5DS89/hKp9BCz9JNN0mfyzIFcvy2fiLO
         OaxmvHqh3Duu3LtcJ2iWvRA6w5OI+eJmTHPg2QAug3Y3f1cT3Yp+yUjHpM6VvBM8nvGe
         mYBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Inn7wAI4099S90cJ55UH3DHvC1EHVfctpsg42FnQOl4=;
        fh=1l/GI9WoMNfzIb99azrWy2pVVfsmQDoxhcAB34McNfw=;
        b=GTc/nDJg9ghFnOtph8Ifjnyw7v8k/5yF5XOb0qyOixQeAqt3X36lW8w14o+Lep3uLj
         OxnwsL1Yv7IqTtRnAKTXmmDbZJ6N6gEWVXTWBpJCZG+RnlMS+WxoUvtSBtqxpnfd05pg
         k/8iIBgf/Ac0CS8h+1LmWBf1EB7dsnqRJzGVKIn0q8mkG5K1+kZJqMgCAwGk5YokhlIx
         tvnA2zdeDt8+giUZ7opDqVfXkGhCDQNAzhFda9hhfISpMVN5HuhRqGyixExuQ1n5dILE
         xclV1AB4We1yb5ToHe+BN0c7ICr4xusXvdK8viZmZ4KB5ZlO9s2iSKx9BAVkyXP9oDlF
         GIWA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798632465; x=1799237265; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Inn7wAI4099S90cJ55UH3DHvC1EHVfctpsg42FnQOl4=;
        b=juE/dZheWhS6cGmoQDEdmf+tsjGIhwG3xc96/d4VyBXsRfD7WpzRnCh03VMNiOS0mP
         u9fLRm/TS8doXOP+qMBiWy9xvljMZ9Dhl3swmMYwAfSskDTulbyQs8JGG+3QjWom1mva
         rmRL2s6cmyGzP0rgq2drJpWixca+7aydhfvT+je0OfnkTzdhJ1cQLYMPYjWK+S8bZaTn
         gIfYjJBuQV11Ja5AIiabe7XTGxmuj8veYBrfW5R5t6ryyko5VZbMySFJ3twsXGKyOVB1
         W0xpnSqp+pudpfo6ihnRKnnTkkFEoibUNuRPz/J9WUJcKS3XPb50SO/J8bykNx1IbQbM
         Z4Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798632465; x=1799237265;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Inn7wAI4099S90cJ55UH3DHvC1EHVfctpsg42FnQOl4=;
        b=OqwwrppKB9LmATnHliSr22GlAoykxKbdO3pSFwjSe/CXnlFbBdjLMhTIx2CpEDRCyN
         IN0mPXuILnHlpONed2kWHg2uysPk/+kMpYm/CpjWblMVnoxCFMTTzp9Be5RMOrE/ebDH
         tjpdbGj2q52xaF5Qui6i6bvybyS2Bt5QiicyLEEbCRlEfkmMeE9S4IWGD+W+OsDWuoXO
         H5pa72qYqfo5CX31Y36EnOFnrLIep1Z5BgaOf5z1zTAo30EujzfZB4dULzwljDO1SAT8
         89KiC4gblfbbnC/Uo14dqyudz1H0at9YU51wdLTyPC5E/qbc/sWtQSb/2cC9wK+rL3Ng
         K+8A==
X-Gm-Message-State: AB4q+uHJXbWUWnCsJwfxhwD7IrCmjUGXhSeZt1lBn9VwajKBky7/e+4/
	LU2HG48qsihq6rQaw8mf5H9/UC+8C3OheaTTPWp1iBhca5veTgv4DQmtmwNlMu989zjmgMIYKn2
	ra8gQhc8Gfmf2OYhxuoc7x2Q+8wCv4qeQsN49WXCX5A==
X-Gm-Gg: AZFdTZf6pQW4ALhEsJfpWqIv/gp4RV+69eDtOCs0x3QCsTjv/6uuWvF6TioNvKfntjI
	y+xI3j61lbBCngMqt7TRApebJedhQlkFgLkq5QjwCFtTywnI6nwnLUAqaHszcpvjHO7zYGuseex
	SQM6w01YCZ4WYiEz3zEGZk8nks1KF9d23xGk1vD3xdNOhPtVti8PqvpVuT+SWDP4/ZOPw1afrB3
	5VphFIdlO69wOvX9Dg6YkgtcV8GdCQmXW0FnZRnodDw0A4NBDYu81uwuM4OmSHbST/CRYOyDfjY
	S+uCK5v7CdV3kr5qYLb9FaRZl3uM863D60Y+X0MJCc0jnyvD1+VdNwKuWoUxseimSaTInb62vdF
	LM2Ea2oNZ+/sgea+r/lKPAMB9AsAF18QDF+DeUHYH2E56VDjzfyqt3zSrH5q4
X-Received: by 2002:a05:651c:2106:b0:3bc:cff7:2e8f with SMTP id
 38308e7fff4ca-3c25367e384mr60088921fa.9.1798632464772; Wed, 30 Dec 2026
 04:07:44 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261230100616.927035-1-diangangli@gmail.com> <sashiko-outbox-292683@kernel.org>
In-Reply-To: <sashiko-outbox-292683@kernel.org>
From: Li Diangang <diangangli@gmail.com>
Date: Wed, 30 Dec 2026 20:07:32 +0800
X-Gm-Features: Aa3M54pYf4WfqyEengnsipdP34O9W39-LSq2HuRA31FLT83IR3-z0qGMdv3Vjvg
Message-ID: <CADPgJOtr0EHfFwF1wJ=EW+s5LLmBVK5-nuLL=JvZyHq2zY2jpw@mail.gmail.com>
Subject: Re: [PATCH] nvme-pci: tear down controller on pci_channel_io_perm_failure
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org, linux-pci@vger.kernel.org, 
	Diangang Li <lidiangang@bytedance.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 30 Dec 2026 at 18:19, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] nvme-pci: permanent failure teardown leaves multipath
>   requeue_list bios hung
> - [Medium] nvme-pci: pci_channel_offline() check skips teardown in
>   nvme_error_detected()
> --
>
> commit c46bae0e32883c810f811357222e64ccc725e583
> Author: Diangang Li <lidiangang@bytedance.com>
>
> nvme-pci: tear down controller on pci_channel_io_perm_failure
>
> This commit updates nvme_error_detected() to transition the controller
> through NVME_CTRL_DELETING to NVME_CTRL_DEAD and queue ctrl.reset_work
> on pci_channel_io_perm_failure when the PCI channel is offline.  It also
> updates nvme_reset_work() to jump directly to teardown without reset
> failure warnings when the controller is already NVME_CTRL_DEAD.
>
> > diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
> > index d594160b14e51..9599f0c6384ca 100644
> > --- a/drivers/nvme/host/pci.c
> > +++ b/drivers/nvme/host/pci.c
>
> [ ... ]
>
> > @@ -3753,6 +3756,7 @@ static void nvme_reset_work(struct work_struct *w=
ork)
> >       dev_warn(dev->ctrl.device, "Disabling device after reset failure:=
 %d\n",
> >                result);
> >       nvme_change_ctrl_state(&dev->ctrl, NVME_CTRL_DELETING);
> > + out_dead:
> >       nvme_dev_disable(dev, true);
> >       nvme_sync_queues(&dev->ctrl);
> >       nvme_mark_namespaces_dead(&dev->ctrl);
>
> [Severity: High]
> Does this teardown path leave multipath bios stranded on
> head->requeue_list?
>
> When pci_channel_io_frozen moves the controller to NVME_CTRL_RESETTING,
> nvme_available_path() still returns true for NVME_CTRL_RESETTING, so
> failed-over and newly submitted bios with no other live path are queued
> onto head->requeue_list in nvme_ns_head_submit_bio().
>
> On pci_channel_io_perm_failure, nvme_change_ctrl_state() only calls
> nvme_kick_requeue_lists() on transitions to NVME_CTRL_LIVE, and
> nvme_mark_namespaces_dead() only marks per-path ns->disk instances dead.
>
> Because nvme_remove() does not run here, bios on head->requeue_list hang
> indefinitely.  Clearing controller paths or synchronizing head->srcu and
> kicking head->requeue_work after marking the controller dead would drain
> and fail them.
>

The existing nvme_reset_work() failure path has the same behavior since
commit c7c16c5b1967 ("nvme-pci: don't unbind the driver on reset
failure").  nvme_mpath_clear_ctrl_paths() and nvme_kick_requeue_lists()
are internal to nvme-core, so draining head->requeue_list when a
controller enters NVME_CTRL_DEAD is better handled in a separate
nvme-core patch.

> [ ... ]
>
> > @@ -4350,8 +4354,13 @@ static pci_ers_result_t nvme_error_detected(stru=
ct pci_dev *pdev,
> >               nvme_dev_disable(dev, false);
> >               return PCI_ERS_RESULT_NEED_RESET;
> >       case pci_channel_io_perm_failure:
> > +             if (!pci_channel_offline(pdev))
> > +                     return PCI_ERS_RESULT_DISCONNECT;
> >               dev_warn(dev->ctrl.device,
> >                       "failure state error detected, request disconnect=
\n");
> > +             nvme_change_ctrl_state(&dev->ctrl, NVME_CTRL_DELETING);
> > +             if (nvme_change_ctrl_state(&dev->ctrl, NVME_CTRL_DEAD))
> > +                     queue_work(nvme_reset_wq, &dev->ctrl.reset_work);
> >               return PCI_ERS_RESULT_DISCONNECT;
> >       }
> >       return PCI_ERS_RESULT_NEED_RESET;
>
> [Severity: Medium]
> Can pci_channel_offline(pdev) be false here even after a prior
> pci_channel_io_frozen?
>
> In Xen PCI passthrough, pcifront_common_process() in
> drivers/pci/xen-pcifront.c forwards both pci_channel_io_frozen and
> pci_channel_io_perm_failure to ->error_detected() without updating
> pcidev->error_state.
>
> When Dom0 recovery fails, this early return skips the disconnect warning
> and teardown, leaving the guest controller hung in NVME_CTRL_RESETTING
> with frozen queues.
>

Before this patch, nvme_error_detected() did not tear down the
controller on pci_channel_io_perm_failure either, and
xen_pcibk_error_detected() calls kill_domain_by_device() on
PCI_ERS_RESULT_DISCONNECT anyway.  pcifront_common_process() never
updates pcidev->error_state, which already affects nvme_timeout() and
nvme_pci_ctrl_is_dead(), so any fix for DomU belongs in xen-pcifront
rather than dropping the pci_channel_offline() check here.

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230100616.92=
7035-1-diangangli@gmail.com?part=3D1

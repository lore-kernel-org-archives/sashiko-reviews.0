Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.11.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505846;
	b=adsM4tpgIVl4VPhvng8kUo/Fq6zOlqhwZnCUAWaq40JEDhRkeORiAvSoDtujjRuLsc2G
	 YoAI3nBQQ9ZLxvhqODqA5S6o2yCjOtPDdZrmh0zZfSvif9o4Qj4IBYF4lwv3walaFC0o6
	 TVwLCDwhujOa10bU5d2PHkhefjqAwjgsqTklW0JOzsZYFwZCtJZwvOBvrNwG0Q4gozaiI
	 5mWH0+x/yb4OlqNLStWspBBH3d9AScpeA3qLpiF62Nm5BHPjtCr1sp7gsR5+9OVJ3bDKy
	 InuJrL4wdZi7Oskqy7RwkMP3iry288BTYCaV7OyJesNQC1IKR3av1m2DxY2VSXW/uSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505846;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=NgMPppdqGeSgv1melEIPcpLLv+q7U/PIA7e1FnhyLME=;
	b=Lo8whgZEAE5OjIFLRS/aRrHAgNRFpppn9sVw7a72DgV+d2oTKS0oQODvl3iB/sO3SNOR
	 GgX+N8WT3N+kIKMIzWMn8Cswnjet+M0Vk5doROEj/uRGbpQ1zsCueS+voEk4I+eys56/A
	 qCJB7SoiTvTk6EaVSe0zQiwjIVzRaIyK4zVg25P8Xmqo/I6z85Yft+N1RQHm+1ZPkt3bh
	 7+VustSWZuoG9pErwcoRml2X/KXVkYI3mSpmdWrFK0V/DnybE4DJKtvoQPNuvohK0zCNi
	 OqUWVYOmvE9/OUjRRaSBfekR/pbNEMvgDCwTmDhdErEdfh6614UcMHdO+YlL3SFs9UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ahmedabdelfattah.dev;
	spf=pass smtp.mailfrom=send.ahmedabdelfattah.dev;
	dkim=pass header.d=ahmedabdelfattah.dev header.i=@ahmedabdelfattah.dev header.a=rsa-sha256 header.s=resend header.b=TmsUQr+E;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=P4xdaTJ9;
	arc=none smtp.remote-ip=54.240.11.31
Received: from a11-31.smtp-out.amazonses.com (a11-31.smtp-out.amazonses.com [54.240.11.31])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57EE3606A32C
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 11:10:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57EE3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ahmedabdelfattah.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.ahmedabdelfattah.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ahmedabdelfattah.dev header.i=@ahmedabdelfattah.dev header.a=rsa-sha256 header.s=resend header.b=TmsUQr+E;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=P4xdaTJ9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=ahmedabdelfattah.dev; t=1797505845;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=By7G+gDBgNAdeoV9MuwOomXnY+P5+zuaIy2qJx6172Q=;
	b=TmsUQr+EquK6/2OnthnXHn5cHDK5XoQAN7hbc/oKPmhZt6EyWvnzX1ffdFVQoFEa
	k/wYXGz7Vn05dg5MDSjMskv/OgZB67rf327UBTiAcUjXr0nn7FqjR7lCw/a8ENhRZuL
	AOBacQLWrXXLjpB54Gp0444GFOF5NOhFEhmiAM6I=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797505845;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=By7G+gDBgNAdeoV9MuwOomXnY+P5+zuaIy2qJx6172Q=;
	b=P4xdaTJ9QpfrSa1Hetmm7DAHh/ut1ZN/WXNUFqi8b86Hcjyieaeebdj5T/0cqMjU
	wFvQkQ9BBLiKPqttObHrrFh/41+KEv9fEW+Ll7KdzjJu4/DBDsUdfx/HiQwEii2hL1L
	BHBK891BZJz8IprXzo4PsZ/LGUX873FDrp8e3Zgs=
In-Reply-To: <sashiko-outbox-275085@kernel.org>
References:
 <20261217-kvm-msr-filter-fastpath-v1-0-0b71a18a249b@ahmedabdelfattah.dev>
 <20261217-kvm-msr-filter-fastpath-v1-1-0b71a18a249b@ahmedabdelfattah.dev>
 <sashiko-outbox-275085@kernel.org>
From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org
Subject: Re: [PATCH 1/2] KVM: x86: Apply the userspace MSR filter in the
 WRMSR fastpath
Message-ID: <010001a283b287df-b04c5967-53ba-4686-bcdd-3527f03a8ff0-000000@email.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Thu, 17 Dec 2026 11:10:45 +0000
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.us-east-1.uCKvsN4fow5iTxhgdfCiLkD52dLS8e5zeZeNIHIyObThYgWj6io55JEpA9Lr59BibvMHOQwybONW0pi/CZ0koY1A1i17AG2yWEV8SeTaUDUkRN5zlcaoQEhviEafOoOqtPZhQs319GE3nsx7+JZeBdmAUyq6td6+kg0Qy2oXHvo=:1.us-east-1.pAEstvQcjyhQNKGKcgSlzI7SVR8ZSG5wSmKwiz/A8Dg=:AmazonSES
X-SES-Outgoing: 2026.12.17-54.240.11.31

On Thu, Dec 17, 2026 at 10:53:05AM +0000, sashiko-bot@kernel.org wrote:
> In addition, every non-fastpath, non-x2APIC WRMSR exit hits the default
> case and returns EXIT_FASTPATH_NONE, where kvm_emulate_msr_write() calls
> kvm_msr_allowed() a second time.

Right, that second lookup is pointless.  x2APIC MSRs bypass the filter
anyway, so the check only matters for MSR_IA32_TSC_DEADLINE.  I'll move
it into that case in v2.

> Moving the check into the MSR_IA32_TSC_DEADLINE case avoids the duplicate
> lookup on non-fastpath exits, and caching whether writes to that MSR are
> allowed in kvm_vm_ioctl_set_msr_filter() (which already synchronizes SRCU
> and kicks vCPUs) would keep SRCU out of the fastpath altogether.

I'd rather not add cached filter state for this.  What's left is one
SRCU read-side section per TSC deadline write handled in the fastpath,
which is small next to the VM-Exit itself, and every WRMSR that goes
through the full path already pays the same.  Happy to do it if the
maintainers prefer, though.

I'll wait a few days for other comments before sending v2.

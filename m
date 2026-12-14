Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258968;
	b=jI0bQTPtmlSX4FzMdjmXuWbIli4UuZFjy4rXDB3qErHVbuJbi38sp+nXhd0ROQzy7okZ
	 oKBw/VAE9+Ym8R4VH/r6FDpg+iLtVB3E614QcZuU+cklI38V6/dDyhKi+jjTeBuUQk4zm
	 3CVRrRUkQeN8xu0EN4y91+inkOgXTRyDiMpdunciLwd8FjeRGmkEXaQYTdIsUraZJxDXE
	 7TXNqtolqplNhiHNN5x8xjC8hFWRZvu00JUpMCzibv9q0Th/qwUJGu3K7wSVCqVPhWFpl
	 g/FBsIhpPPZ9B5ALt6tG5wi0qIgD9r6xQXd+u4L0NAWzdQLIvLw3g2N9aWLUMCkj0OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=MmBUvh9dgQzFbBAoXGk1zviSp3rJl4l0dJuokBK+EJo=;
	b=j8pqiqVQaEKmrWKCdvZkLw2Qxa58btF2tBocTuwrPhqaeBEIcIIyMw8ddK6oftCNiWGm
	 OvoJ+rLJsTu2QTZ5FhErLmvhuoTGK6Qg4gQ2eJhaCcR2dD2yGxPg0MQy+pbA/Z33wRVMD
	 9G1Btaro3AvMu+tRlB1q5CrOU3RiHtyas/W2iDlTGo+A3KQ0uAwpw0UrHUJDrLBhBFN90
	 YHBAuA47cbpTufFbLcKF5BytGO4Q6E0l9RLh6fTeO0endiG5RYu62aVlHe+cz8ptawnqS
	 y3OQVvsHDE6jBIVp/vOsW70drhpBmMGW8KuacYQttEEef7tNhKayJ09XOp1+CSbJ9ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=czDznDrp;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F011606A69C
	for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 14:36:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F011606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=czDznDrp
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso2784575e9.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 14 Dec 2026 06:36:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797258965; x=1797863765; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MmBUvh9dgQzFbBAoXGk1zviSp3rJl4l0dJuokBK+EJo=;
        b=czDznDrp9ZpocI91a5xQqVfNiBdinDrIxo3UdDjkSxjDGBKT3SClKtizZLQzaAiCbs
         lRVHw/Z8IvYt1U5DTCzMJKT7zpC2jA4dOJNwIUA/nGA8QOCEjCMel61hYFAJjexLBO67
         UDNQ5F3SwEg1xn/muiICM2Zg5c91GnNmXfW9hcWInPuRCVu00ePLqtkbSGA+TU6uFcSJ
         969VC9brzRvAuhS2kSLo1+e9tvOcv7+wPr8FQYJ2yjp+bqIS4YLwRtGf5EoP256ZJCrU
         0EES8sUQNb3BRyHeEbRQAHxQypPYp8GyYgaJsuiG6q4EK3PB+1P3MDrsdoEyO8rHd4cg
         cbmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258965; x=1797863765;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MmBUvh9dgQzFbBAoXGk1zviSp3rJl4l0dJuokBK+EJo=;
        b=TVPDCQyR3ZL/eR9NJc4PevbsR2MfnqLMUd23+g/Nkx6UC+AF1Ukw1DNr7YTaKkebdq
         xq2GJfMgFa722lSWRFDSpcrBDjMF8IZrd4vMrsQ6dbIeykK0XE+KEsJ4hgkYWToySIkD
         NgqY/LSf5KpPn92622sGPx5Al8fBg4AsfzD2YjagF6m2b8WRXYMwB6yi5nnWFHiThNIZ
         aAmvO5NReiRyz+c+zyEQx/dY0nq0kpzLnEUCeQrqgFySdGwrSe2jFFVaxdEEhaFYRoIF
         WwmVfIcXzN7iSTFmJgA9ciG2QstIY9eL9/M06ABu63sQzItg7US2p2OMbULYWPdLDRP9
         SKwA==
X-Gm-Message-State: APuU4Z9ZOgBOVLjwWOTEhOPlbYIRTm6i7j6xHNAunMv9GQ37hzhHWtSq
	AnyKIP5H5mwdmVHtaWwtSOAo8r+Mj3C7Y7ok9jFITuKxUkqsSXtER2mbL7F9oe92ZKA=
X-Gm-Gg: AZFdTZejc1j9vRpw3twLg8anJBR1JT22MedIwNQP+sHFb5xekfj39Z3+izwORl5HSOD
	lXzr2sMCD9JuPEh1Y8/EvXhQ295P5fIJqsrNAoaxcAgtfbN6WflW8jQvAguJL6SqfRCc7TkpxbZ
	lFV11NLaIKFiJ8DK+p7VAt1mZhMXDMIOMhhf8BcmsuwhkG1WUrg37sUFBu50AnPc/HfWiC5H8At
	Pig5/QVmrOuMp0jMjYOAGhHlJnptKwXFh3BcwFDVnStq9ENGOBVFjk5F/NPnTMz3cgRDCIkxLyG
	s7bwHT8e7XVxZBlfwJpOvrbVPBe9InCZyUS3gKyCeyft1wYrY0nq9FEJ23bCp9W4b6qE8piC0lw
	YpWJ563V17zZoHNOwjCxea/3mSh0EHAMHKadkrGDeRhpnWPYAysCEbEjSlioWhg6cv0JmCBEB3r
	l3zsubZIQAb4udXRjz9+ZHRKug/bMQBeFks0laYit6hb+3s5vAcv04D+ocHyqNnsauQ3rypWWHL
	QTHW5nCtHtyeAOtvQBo43vGzmZ//TagilhmJDOyR/xay/LlkAAE8kYgebkCzCfVQFaApY8hD1o7
	9YN0zrfHEQN4mjs9omFpKwmtiQLQ9xo=
X-Received: by 2002:a05:600c:83c9:b0:4bc:8888:bef8 with SMTP id 5b1f17b1804b1-4bc88d50b55mr82268835e9.35.1797258965586;
        Mon, 14 Dec 2026 06:36:05 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm2791615e9.10.2026.12.14.06.36.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:36:05 -0800 (PST)
Date: Mon, 14 Dec 2026 15:36:03 +0100
From: Petr Mladek <pmladek@suse.com>
To: Chris Down <chris@chrisdown.name>
Cc: sashiko-reviews@lists.linux.dev,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	John Ogness <john.ogness@linutronix.de>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Tony Lindgren <tony.lindgren@linux.intel.com>, kernel-team@fb.com,
	Joel Granados <joel.granados@kernel.org>, printk@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	Xuanqiang Luo <xuanqiang.luo@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH v9 06/18] printk: Introduce per-console loglevel support
Message-ID: <ax_-0yFytjSOwPhQ@pathway.suse.cz>
References: <cover.1796617059.git.chris@chrisdown.name>
 <1ca260445f025f239da5e2991d44bbf5a7aa670b.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253281@kernel.org>
 <axtvr25gWQdwHibM@chrisdown.name>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axtvr25gWQdwHibM@chrisdown.name>

On Thu 2026-12-10 22:36:15, Chris Down wrote:
> sashiko-bot@kernel.org writes:
> >Does returning LLS_LOCAL whenever con_level > 0 break callers that set
> >console_loglevel to CONSOLE_LOGLEVEL_SILENT to suppress console output?
> 
> It does for vkdb_printf(), which is the only place that does this. With
> LOGGING set in kdb, a legacy console with its own loglevel can print what
> kdb_msg_write() has just written to it a second time.
> 
> As far as I can see this already doesn't work for an nbcon console with a
> printer thread, because the thread prints the record after vkdb_printf()
> has put console_loglevel back.
> 
> Petr, John, I can think of two ways to handle it:
> 
> 1. Have console_effective_loglevel() use the global loglevel when it is
>    CONSOLE_LOGLEVEL_SILENT, so that 0 also silences a console with its own
>    loglevel. kdb then stays as it is and the same would then go for a 0
>    from loglevel=0 or kernel.printk.
> 
> 2. Leave this series as it is, and give kdb a way to store a record
>    without printing it, eg. a flag on the record like LOG_FORCE_CON. That
>    would cover the nbcon case as well, but it's a separate piece of work.

I personally prefer the 2nd solution. I would call the flag
"LOG_IGNORE_CON". I think that we could set it automatically:

--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -2548,6 +2548,10 @@ int vprintk_store(int facility, int level,
 	if (is_printk_force_console())
 		flags |= LOG_FORCE_CON;
 
+	/* kdb writes the messages to a console directly. */
+	if (kdb_printf_cpu >= 0)
+		flags |= LOG_IGNORE_CON;
+
 	if (is_printk_ignore_con_level())
 		flags |= LOG_IGNORE_PER_CON;

Note that I did the above change on top of this patchset.
You might need to rebase it for this patch.

Best Regards,
Petr

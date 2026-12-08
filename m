Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768810;
	b=jb23oN7T4G78VdghCN0cC488HHQxZPrc9exGWACS4ihxXfSnKyaRDFRYm6c77nwgA0Fi
	 bAH4j3SgL98rHJW5m1FkFfWDb8e7v05R2LAaIgV3h/No3RNfEMbAfMJEcIahDm/g5K0EB
	 U1XM6hMMBXEMMQyCR1FZAREBArOkbwOk5Ll7ZodH5T44ZTirDF6GCmgD/2FZ3Vuxl2RMB
	 Q6w5bHCpAaJos/75poVInlYcxUd6t9Fgdx1o/gmdvkNtDaLJ9DdC7vHR9dslbTVgoeSyD
	 wgaO06SbCNeMDkBvoRKZMHwLmeewZ6BvcIIyK5IWqv66sGlcJJ5fslVlP2dgvl6xNSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rxI0BCQWNt7whpDmlhKpo06yx5nSKTESVRlSmvfXmyM=;
	b=RgIR6u2zGf55y07ovpR7yUDSpEvkOHyrfwFBX1pCh9dHsPAFw5H5lHARv4v9yBfKuCqF
	 SEZ206AzEs1Dd4LXw1NitxjkRFbettvWdjueq4wfYajW3FxwTLHxYGtdT/PojEr17CfB4
	 mz7n9r14VB0A0v0Eh1QcAQKZe1a/9fuD5atdumB+/my/JMkzrnkFGx7iPoKvyVm4L9JrT
	 2wm+ieWCc4oe6i+oAF4wiS9U4FIZXp3SVbNKmAxCjMfh55qc6MsrtJk0OglU7T+spds1W
	 yLG656SZKxHXHfyCB83ipeejD9qhsz7AD+7QXtVPPHOYeclv2lIPs7eH09e7j6Czklw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=i9UhYWrK;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E20C606A32D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 22:26:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E20C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=i9UhYWrK
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386c336eab8so1509496eec.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 14:26:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796768809; x=1797373609; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rxI0BCQWNt7whpDmlhKpo06yx5nSKTESVRlSmvfXmyM=;
        b=i9UhYWrK4VmiXX5ZXpz/B8NN0MWsAwCDKurMUrJC5aX4rt62X7XSdQqEN4lm6nHBId
         AGHH3jLydi0Ya2dUT3tM2ymmzCWpaqlXrakiXJzT7Re4lRlW3iFADXWeO6flr3N5ybsl
         6ZGC+5a1niejHDlk8dF0sCQrqPBw6T64lxJO3R/s3iEQvGT6Zw1Fn+nCXSAUXqeccd2B
         93UAW+sh8bg1fsGvfDcWZlYq/ENW8sDJh/UevrUnZXohkjLA32nvPVfZnVaZ3d4Gn78n
         cIklAJVp0xfEBal8mpucgUrl7Gqneo5XAbFyOmZSohzMyCrpIllHjT4hlBrHmxdNufJN
         DQiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796768809; x=1797373609;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rxI0BCQWNt7whpDmlhKpo06yx5nSKTESVRlSmvfXmyM=;
        b=rKoEpHkVhkl+PHNgZcBkpUYW8xgJZ9k5RceeK4LsnWJ2r+zoQ2Vzow1AlmupEyLnho
         tXGB73KGklQcVnvYmQs7x8CUJvnaQjPBYAWzN0xp7nalk5RlgrlUNRH0WJ1Fibt1XJL7
         jNR/tJtNzGNM7lQIJoqNJQplK1usgEFM5hrswDLbQRrD0yLVGH1RWygy1078LLKhKVNO
         e2T3RoxnbnCr1usR9g7gj8BkckyMVY7cHs/LcmPueMOvHxzwOTrPZPFMaGuzmTGHKYn+
         q7s9RCUozOohNCOljme24fXGtOt4TiJC5xZf5IZG9Q1aUgnBB62+U6I3jAaOTpccm2uJ
         o20g==
X-Gm-Message-State: AB4q+uFX5Q7xuPIroUVIakUBG/AWIRmMXJyYdaMyfrEfP9Nxw5XSlXQ/
	mrZNEumQqNj8K7W12YL8aB7ktpn3PurhVNLVaU46SV60keTrVqC22rBEoGpldPG5T5BLLPCGS6h
	nFJBQMIs=
X-Gm-Gg: AZFdTZfbNApBFcZkkJsJjuXcwqUVnzFsKod8rMyE+0p80dx9VFX3po3N81lAuvXhUOk
	gLg3PiIy9cRhbFSZ2HBbrq7zQ95f3LjWHnITYWjf8kezgSbH1sXDdEC7poWIP2dFOr7dy2KFasI
	N3qibP0wJlg4JS38YkhBluHYNY83BLNStd0/O2QNHAnKJhZBd6F0C/7ISmVhjewmg1knXuPJm0h
	S/0gP2biWBWbZXPW5VX90WBzTVbcWW7TYqVrFFVDPExt3epxR1HYY9knP2osvjaVIq1v6/tRUve
	qeW2O5qRavLojQ6DK2sZnYXGGP43/HcWWCVSWW30ODbj1EyeTBQ8hl2VYogzR3HMifalT67Vawp
	D3P4WwdV7BcaIz0/a7gf38KqEIdtxyaL87yfEDGYDsCAdVJfRFlHchY39LfSxxtA3A5v6FJJ/uI
	sNd+eVyHhgZrJruSFh5Jz/iPzGXKrK3QgfJ3oqOGHLGAWeUTQQZW2jAWPzbfvj+fzeDO8DITk8w
	vt4NfXnabw/EPZkzXAhzFwbt68VMDPaVgzBWTwu5Ne46oaqvsCl0esToxyn6bY0UgcT0eJvI1p/
	gjJeGvtAyVzodfAx1oRIGCSBhMwIdOC56OWVJGV169EBJVO9u/F0+K4B8c1N3GgzYJYvE4TcN7r
	I3+xUArELbxjVqJ9oak+z97vdGbw0hc/E5xxGEsetfJy/968HcO2o3YPgLcdMF6pJEFhs
X-Received: by 2002:a05:7300:b214:b0:387:632e:ab64 with SMTP id 5a478bee46e88-389bc3aa883mr1088749eec.13.1796768809104;
        Tue, 08 Dec 2026 14:26:49 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befdf9b1sm1127636eec.27.2026.12.08.14.26.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 14:26:48 -0800 (PST)
Message-ID: <9991bdf4-dbd9-4b5d-bf5a-f2a548019141@kernel.dk>
Date: Tue, 8 Dec 2026 15:26:48 -0700
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] vhost/vsock: honor IOCB_NOWAIT for IOTLB message
 reads
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org, virtualization@lists.linux.dev,
 "Michael S. Tsirkin" <mst@redhat.com>, Eugenio Perez <eperezma@redhat.com>
References: <20261207-nowait-vhost-v1-0-229d49a6e670@kernel.dk>
 <20261207-nowait-vhost-v1-2-229d49a6e670@kernel.dk>
 <sashiko-outbox-257515@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <sashiko-outbox-257515@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Does setting FMODE_NOWAIT unconditionally here expose the blocking
> vhost_vsock_chr_write_iter() path to IOCB_NOWAIT callers?

Same issue as in patch 1, and same fix will apply there.

-- 
Jens Axboe

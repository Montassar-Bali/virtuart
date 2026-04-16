<?php

namespace App\Controller\User;

use App\Repository\ActivityModuleRepository;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Attribute\Route;
use Symfony\Component\Security\Http\Attribute\IsGranted;

#[Route('/dashboard')]
#[IsGranted('ROLE_USER')]
class DashboardController extends AbstractController
{
    #[Route('', name: 'app_user_dashboard')]
    public function index(ActivityModuleRepository $moduleRepository): Response
    {
        return $this->render('user/dashboard.html.twig', [
            'modules' => $moduleRepository->findBy(['name' => 'Music Production', 'status' => 'ACTIVE']),
        ]);
    }
}

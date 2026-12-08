import CommissionJobsPage, { commissionMetadata } from '@/components/CommissionJobsPage';

export const revalidate = 60;
export const generateMetadata = () => commissionMetadata('pims');

export default function Page() {
  return <CommissionJobsPage id="pims" />;
}
